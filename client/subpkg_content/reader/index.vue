<script setup lang="ts">
import { computed, nextTick, ref, watch } from 'vue';
import { onHide, onLoad, onResize, onUnload } from '@dcloudio/uni-app';
import { bookApi, bookshelfApi } from '@/api/index';
import { getToken } from '@/utils/auth';

type ReaderTheme = 'light' | 'beige' | 'green' | 'gray' | 'dark';

type MenuButtonRect = {
  top?: number;
  bottom?: number;
  left?: number;
  right?: number;
  width?: number;
  height?: number;
};

// bookId：当前正在阅读的书籍 ID。
const bookId = ref<number | null>(null);
// chapters：当前书籍的章节目录列表。
const chapters = ref<Array<Record<string, unknown>>>([]);
// currentChapter：当前正在阅读的章节内容。
const currentChapter = ref<Record<string, unknown> | null>(null);
// contentPages：当前章节按屏幕拆分后的分页内容。
const contentPages = ref<string[]>([]);
// currentPageIndex：当前章节内正在阅读的分页下标。
const currentPageIndex = ref(0);
// showChrome：是否展示顶部栏和底部工具栏。
const showChrome = ref(true);
// showSettings：是否显示阅读设置弹层。
const showSettings = ref(false);
// showCatalog：是否显示章节目录侧边弹层。
const showCatalog = ref(false);
// catalogLoading：章节目录侧边弹层的加载状态。
const catalogLoading = ref(false);
// fontSize：阅读正文的字号大小。
const fontSize = ref(34);
// lineHeightLevel：阅读正文的行距档位。
const lineHeightLevel = ref(3);
// theme：当前阅读主题。
const theme = ref<ReaderTheme>('beige');
// nightMode：是否处于夜间模式。
const nightMode = ref(false);
// settingsKey：设置弹层的重渲染 key。
const settingsKey = ref(0);
// readerNavHorizontalPaddingRpx：顶部导航左右基础留白。
const readerNavHorizontalPaddingRpx = 30;
// readerContentTopGapRpx：正文与顶部导航之间的阅读留白。
const readerContentTopGapRpx = 34;
// readerContentBottomGapRpx：正文与底部页码之间的阅读留白。
const readerContentBottomGapRpx = 18;
// readerContentHorizontalPaddingRpx：阅读正文左右两侧的总留白，用于分页宽度估算。
const readerContentHorizontalPaddingRpx = 72;
// readerBarTopPaddingRpx：底部工具栏顶部内边距。
const readerBarTopPaddingRpx = 18;
// readerBarBottomPaddingRpx：底部工具栏底部基础内边距。
const readerBarBottomPaddingRpx = 18;
// readerBarContentHeightRpx：底部工具栏图标、文字和间距的估算高度。
const readerBarContentHeightRpx = 72;
// readerPageFooterHeightRpx：页码区域的估算高度。
const readerPageFooterHeightRpx = 32;
// readerPageFooterGapRpx：页码与底部工具栏之间的间距。
const readerPageFooterGapRpx = 18;
// readerChapterTitleFontRpx：章节标题字号，用于第一页分页高度扣减。
const readerChapterTitleFontRpx = 36;
// readerChapterTitleMarginRpx：章节标题与正文之间的间距，用于第一页分页高度扣减。
const readerChapterTitleMarginRpx = 34;
// readerChapterTitleLineHeight：章节标题估算行高倍数。
const readerChapterTitleLineHeight = 1.2;
// screenWidth：设备屏幕宽度。
const screenWidth = ref(375);
// screenHeight：设备屏幕高度。
const screenHeight = ref(667);
// safeBottom：底部安全区高度。
const safeBottom = ref(0);
// navBarHeight：根据状态栏和微信胶囊计算出的自定义导航总高度，默认值用于首屏渲染兜底。
const navBarHeight = ref((142 * screenWidth.value) / 750);
// navTopPadding：顶部导航内容距离屏幕顶部的动态留白，默认值用于首屏渲染兜底。
const navTopPadding = ref((78 * screenWidth.value) / 750);
// navRightPadding：顶部导航右侧动态留白，用于避开微信胶囊按钮，默认值用于首屏渲染兜底。
const navRightPadding = ref((readerNavHorizontalPaddingRpx * screenWidth.value) / 750);
// navContentHeight：顶部导航内容区高度，优先与微信胶囊高度对齐，默认值用于首屏渲染兜底。
const navContentHeight = ref((44 * screenWidth.value) / 750);
// loading：章节加载状态。
const loading = ref(false);
// lastSavedChapterId：最近一次同步到书架的章节进度标识。
const lastSavedChapterId = ref<string | null>(null);

// nightModeIcon：夜间模式按钮图标名。
const nightModeIcon = computed(() => (nightMode.value ? 'eye' : 'eye-off'));
// safeLineHeight：根据行距档位计算出来的实际行高倍率。
const safeLineHeight = computed(() => {
  const level = Number(lineHeightLevel.value);
  const safeLevel = Number.isFinite(level) ? Math.min(5, Math.max(0, level)) : 3;
  return Number((1.36 + safeLevel * 0.16).toFixed(2));
});
// lineHeightText：当前行距展示文案。
const lineHeightText = computed(() => safeLineHeight.value.toFixed(2));
// currentPageText：当前分页正文。
const currentPageText = computed(() => contentPages.value[currentPageIndex.value] || '');
// pageLabel：当前分页进度文案。
const pageLabel = computed(() => `${Math.min(currentPageIndex.value + 1, contentPages.value.length || 1)}/${contentPages.value.length || 1}`);
// currentChapterId：当前正在阅读的章节 ID，用于目录中高亮选中章节。
const currentChapterId = computed(() => Number(currentChapter.value?.id || 0));
// catalogContextSize：目录打开时在当前章节前保留的章节数量，方便直接选择前面的章节。
const catalogContextSize = 5;
// currentCatalogAnchor：目录滚动定位锚点，打开目录时定位到当前章节前几章而不是当前章本身。
const currentCatalogAnchor = computed(() => {
  if (!currentChapterId.value) return '';
  const currentIndex = chapters.value.findIndex((chapter) => Number(chapter.id) === currentChapterId.value);
  if (currentIndex <= 0) return `catalog-chapter-${currentChapterId.value}`;
  const anchorIndex = Math.max(0, currentIndex - catalogContextSize);
  const anchorChapterId = Number(chapters.value[anchorIndex]?.id || currentChapterId.value);
  return `catalog-chapter-${anchorChapterId}`;
});

// themes：阅读主题配置。
const themes: Array<{ key: ReaderTheme; color: string }> = [
  { key: 'light', color: '#ffffff' },
  { key: 'beige', color: '#f4ead6' },
  { key: 'green', color: '#d7ead6' },
  { key: 'gray', color: '#d8d8d8' },
  { key: 'dark', color: '#1e2028' },
];

// themeStyles：根据当前主题生成页面颜色。
const themeStyles = computed(() => {
  const map: Record<ReaderTheme, Record<string, string>> = {
    light: { bg: '#f7f8fb', paper: '#ffffff', fg: '#30343b', muted: '#8d7d67', bar: 'rgba(255,255,255,0.94)' },
    beige: { bg: '#f2e8d7', paper: '#f7ecd9', fg: '#493b2b', muted: '#8d7d67', bar: 'rgba(247,236,217,0.94)' },
    green: { bg: '#cfe4d0', paper: '#d9edd9', fg: '#263929', muted: '#667c68', bar: 'rgba(217,237,217,0.94)' },
    gray: { bg: '#d8d8d8', paper: '#e6e6e6', fg: '#333333', muted: '#707070', bar: 'rgba(230,230,230,0.94)' },
    dark: { bg: '#171922', paper: '#1f222d', fg: '#c9ccd6', muted: '#858b9a', bar: 'rgba(31,34,45,0.96)' },
  };
  return map[theme.value];
});

// bottomBarHeight：底部工具栏加底部安全区后的实际占位高度。
const bottomBarHeight = computed(() => rpxToPx(readerBarTopPaddingRpx + readerBarContentHeightRpx + readerBarBottomPaddingRpx) + safeBottom.value);
// readerContentTopPadding：正文顶部实际留白，避开自定义导航。
const readerContentTopPadding = computed(() => navBarHeight.value + rpxToPx(readerContentTopGapRpx));
// readerContentBottomPadding：正文底部实际留白，避开页码和底部工具栏。
const readerContentBottomPadding = computed(() => bottomBarHeight.value + rpxToPx(readerPageFooterHeightRpx + readerContentBottomGapRpx));
// readerNavStyle：顶部导航动态样式，适配不同机型的状态栏和胶囊位置。
const readerNavStyle = computed(() => {
  const navBottomPadding = Math.max(0, navBarHeight.value - navTopPadding.value - navContentHeight.value);
  return {
    background: themeStyles.value.bg,
    height: `${navBarHeight.value}px`,
    paddingTop: `${navTopPadding.value}px`,
    paddingRight: `${Math.max(navRightPadding.value, rpxToPx(readerNavHorizontalPaddingRpx))}px`,
    paddingBottom: `${navBottomPadding}px`,
    paddingLeft: `${rpxToPx(readerNavHorizontalPaddingRpx)}px`,
  };
});
// readerContentStyle：正文容器动态样式，保证真实显示高度和分页估算一致。
const readerContentStyle = computed(() => ({
  background: themeStyles.value.paper,
  paddingTop: `${readerContentTopPadding.value}px`,
  paddingBottom: `${readerContentBottomPadding.value}px`,
}));
// readerBarStyle：底部工具栏动态样式，补齐底部安全区。
const readerBarStyle = computed(() => ({
  background: themeStyles.value.bar,
  paddingTop: `${rpxToPx(readerBarTopPaddingRpx)}px`,
  paddingBottom: `${rpxToPx(readerBarBottomPaddingRpx) + safeBottom.value}px`,
}));
// readerPageFooterStyle：页码动态位置，确保不压到底部工具栏。
const readerPageFooterStyle = computed(() => ({
  bottom: `${bottomBarHeight.value + rpxToPx(readerPageFooterGapRpx)}px`,
}));

// rpxToPx：把设计稿 rpx 尺寸换算成当前设备的 px 尺寸。
function rpxToPx(rpx: number): number {
  return (Number(rpx) * screenWidth.value) / 750;
}

// getMenuButtonRect：读取微信右上角胶囊按钮尺寸，非微信端或异常时返回空对象。
function getMenuButtonRect(): MenuButtonRect {
  const uniWithMenu = uni as unknown as { getMenuButtonBoundingClientRect?: () => MenuButtonRect };
  try {
    return uniWithMenu.getMenuButtonBoundingClientRect?.() || {};
  } catch {
    return {};
  }
}

// updateReaderChromeMetrics：根据状态栏、胶囊和安全区更新阅读器上下栏尺寸。
function updateReaderChromeMetrics(windowInfo: UniApp.GetWindowInfoResult): void {
  const statusBarHeight = Number(windowInfo.statusBarHeight || 0);
  const menuButtonRect = getMenuButtonRect();
  const menuTop = Number(menuButtonRect.top || 0);
  const menuLeft = Number(menuButtonRect.left || 0);
  const menuHeight = Number(menuButtonRect.height || 0);

  if (menuTop > 0 && menuHeight > 0) {
    const menuVerticalGap = Math.max(6, menuTop - statusBarHeight);
    navTopPadding.value = menuTop;
    navContentHeight.value = menuHeight;
    navBarHeight.value = menuTop + menuHeight + menuVerticalGap;
    navRightPadding.value = menuLeft > 0 ? screenWidth.value - menuLeft + rpxToPx(16) : rpxToPx(readerNavHorizontalPaddingRpx);
    return;
  }

  navTopPadding.value = statusBarHeight + rpxToPx(18);
  navContentHeight.value = rpxToPx(44);
  navBarHeight.value = navTopPadding.value + navContentHeight.value + rpxToPx(16);
  navRightPadding.value = rpxToPx(readerNavHorizontalPaddingRpx);
}

// initScreenInfo：读取设备窗口尺寸，用于估算分页内容。
function initScreenInfo(): void {
  // windowInfo：微信小程序新窗口信息 API，避免使用已废弃接口。
  const windowInfo = uni.getWindowInfo();
  // deviceInfo：设备信息兜底，防止部分机型返回值异常。
  const deviceInfo = uni.getDeviceInfo() as unknown as Record<string, unknown>;
  screenWidth.value = Number(windowInfo.windowWidth || deviceInfo.screenWidth || 375);
  screenHeight.value = Number(windowInfo.windowHeight || deviceInfo.screenHeight || 667);
  safeBottom.value = Number(windowInfo.safeAreaInsets?.bottom || 0);
  updateReaderChromeMetrics(windowInfo);
}

// normalizeContent：清理章节正文，保留段落换行。
function normalizeContent(content: unknown): string {
  return String(content || '')
    .replace(/\r\n/g, '\n')
    .replace(/\r/g, '\n')
    .replace(/\n{3,}/g, '\n\n')
    .trim();
}

// getPageMetrics：按真实阅读区域、字号和行距估算每页可容纳的行数和每行字数。
function getPageMetrics(): { charsPerLine: number; linesPerPage: number; firstPageLines: number } {
  const pxPerRpx = screenWidth.value / 750;
  const fontPx = Math.max(12, fontSize.value * pxPerRpx);
  const linePx = fontPx * safeLineHeight.value;
  const horizontalPadding = readerContentHorizontalPaddingRpx * pxPerRpx;
  const verticalPadding = readerContentTopPadding.value + readerContentBottomPadding.value;
  const usableWidth = Math.max(240, screenWidth.value - horizontalPadding);
  const usableHeight = Math.max(linePx * 6, screenHeight.value - verticalPadding);
  const chapterTitleHeight = currentChapter.value?.title
    ? rpxToPx(readerChapterTitleFontRpx * readerChapterTitleLineHeight + readerChapterTitleMarginRpx)
    : 0;
  const charsPerLine = Math.max(10, Math.floor(usableWidth / (fontPx * 0.9)));
  const linesPerPage = Math.max(10, Math.floor(usableHeight / linePx));
  const firstPageLines = Math.max(6, Math.floor((usableHeight - chapterTitleHeight) / linePx));
  return { charsPerLine, linesPerPage, firstPageLines };
}

// getTextLineCount：按每行字数估算一段文字实际占用的行数。
function getTextLineCount(text: string, charsPerLine: number): number {
  if (!text) return 1;
  return Math.max(1, Math.ceil(text.length / charsPerLine));
}

// splitTextByLines：把超长段落按剩余行数切开。
function splitTextByLines(text: string, charsPerLine: number, maxLines: number): { text: string; lines: number; rest: string } {
  const safeLines = Math.max(1, maxLines);
  const maxChars = Math.max(charsPerLine, charsPerLine * safeLines);
  const chunk = text.slice(0, maxChars);
  return {
    text: chunk,
    lines: getTextLineCount(chunk, charsPerLine),
    rest: text.slice(maxChars),
  };
}

// paginateContent：按行数把章节正文拆成分页内容。
function paginateContent(content: unknown): string[] {
  const text = normalizeContent(content);
  if (!text) return [''];
  const { charsPerLine, linesPerPage, firstPageLines } = getPageMetrics();
  const pages: string[] = [];
  const currentParts: string[] = [];
  let currentLines = 0;

  // getCurrentLineLimit：根据当前是否为第一页返回对应的可用行数。
  const getCurrentLineLimit = () => (pages.length === 0 ? firstPageLines : linesPerPage);

  for (const paragraph of text.split('\n')) {
    let rest = paragraph;
    if (!rest) {
      if (currentLines + 1 > getCurrentLineLimit() && currentParts.length) {
        pages.push(currentParts.join('\n'));
        currentParts.length = 0;
        currentLines = 0;
      }
      currentParts.push('');
      currentLines += 1;
      continue;
    }

    while (rest) {
      const currentLineLimit = getCurrentLineLimit();
      const remainingLines = currentLineLimit - currentLines;
      if (remainingLines <= 0 && currentParts.length) {
        pages.push(currentParts.join('\n'));
        currentParts.length = 0;
        currentLines = 0;
        continue;
      }

      const paragraphLines = getTextLineCount(rest, charsPerLine);
      if (paragraphLines <= Math.max(1, currentLineLimit - currentLines)) {
        currentParts.push(rest);
        currentLines += paragraphLines;
        rest = '';
        continue;
      }

      const chunk = splitTextByLines(rest, charsPerLine, Math.max(1, currentLineLimit - currentLines));
      currentParts.push(chunk.text);
      currentLines += chunk.lines;
      rest = chunk.rest;

      if (currentLines >= currentLineLimit && currentParts.length) {
        pages.push(currentParts.join('\n'));
        currentParts.length = 0;
        currentLines = 0;
      }
    }
  }

  if (currentParts.length) pages.push(currentParts.join('\n'));
  return pages.length ? pages : [''];
}

// rebuildPages：根据当前章节内容和阅读设置重新分页。
function rebuildPages(keepRatio = true): void {
  const oldPageCount = Math.max(1, contentPages.value.length);
  const ratio = oldPageCount > 1 ? currentPageIndex.value / (oldPageCount - 1) : 0;
  contentPages.value = paginateContent(currentChapter.value?.content);
  const nextIndex = keepRatio ? Math.round(ratio * Math.max(0, contentPages.value.length - 1)) : 0;
  currentPageIndex.value = Math.min(Math.max(0, nextIndex), Math.max(0, contentPages.value.length - 1));
}

// load：加载章节目录和当前章节内容。
async function load(currentBookId: number, chapterId: number, pageIndex = 0): Promise<void> {
  loading.value = true;
  bookId.value = currentBookId;
  try {
    const [chapterList, chapter] = await Promise.all([
      chapters.value.length ? Promise.resolve(chapters.value) : bookApi.chapters(currentBookId),
      bookApi.chapter(currentBookId, chapterId),
    ]);
    chapters.value = chapterList as Array<Record<string, unknown>>;
    currentChapter.value = chapter;
    rebuildPages(false);
    currentPageIndex.value = Math.min(Math.max(0, pageIndex), Math.max(0, contentPages.value.length - 1));
    void syncReadingProgress();
  } finally {
    loading.value = false;
  }
}

// findIdx：查找当前章节在目录中的位置。
function findIdx(): number {
  if (!currentChapter.value) return -1;
  return chapters.value.findIndex((chapter) => Number(chapter.id) === Number(currentChapter.value!.id));
}

// prevChapter：切换到上一章。
function prevChapter(): void {
  const index = findIdx();
  if (index <= 0) {
    uni.showToast({ title: '已经是第一章', icon: 'none' });
    return;
  }
  const target = chapters.value[index - 1];
  void load(Number(bookId.value), Number(target.id));
}

// nextChapter：切换到下一章。
function nextChapter(): void {
  const index = findIdx();
  if (index === -1 || index >= chapters.value.length - 1) {
    uni.showToast({ title: '已经是最新章', icon: 'none' });
    return;
  }
  const target = chapters.value[index + 1];
  void load(Number(bookId.value), Number(target.id));
}

// prevPage：切换到上一页，章节开头时进入上一章末页。
function prevPage(): void {
  if (currentPageIndex.value > 0) {
    currentPageIndex.value -= 1;
    void syncReadingProgress();
    return;
  }
  const index = findIdx();
  if (index <= 0) {
    uni.showToast({ title: '已经是第一页', icon: 'none' });
    return;
  }
  const target = chapters.value[index - 1];
  void load(Number(bookId.value), Number(target.id), 9999);
}

// nextPage：切换到下一页，章节末尾时进入下一章。
function nextPage(): void {
  if (currentPageIndex.value < contentPages.value.length - 1) {
    currentPageIndex.value += 1;
    void syncReadingProgress();
    return;
  }
  nextChapter();
}

// onReadTap：点击阅读区域，左侧上一页，中间显示工具栏，右侧下一页。
function onReadTap(event: { detail?: { x?: number } }): void {
  const x = Number(event.detail?.x ?? screenWidth.value / 2);
  if (x < screenWidth.value * 0.28) {
    prevPage();
    return;
  }
  if (x > screenWidth.value * 0.72) {
    nextPage();
    return;
  }
  showChrome.value = !showChrome.value;
}

// back：返回上一页。
function back(): void {
  void syncReadingProgress(true);
  uni.navigateBack();
}

// openCatalog：打开章节目录侧边弹层，目录为空时补充拉取当前书籍章节。
async function openCatalog(): Promise<void> {
  showChrome.value = true;
  showCatalog.value = true;
  if (!bookId.value || chapters.value.length) return;
  catalogLoading.value = true;
  try {
    chapters.value = (await bookApi.chapters(bookId.value)) as Array<Record<string, unknown>>;
  } catch {
    uni.showToast({ title: '目录加载失败，请稍后重试', icon: 'none' });
  } finally {
    catalogLoading.value = false;
  }
}

// selectCatalogChapter：选择目录中的章节并切换到对应正文内容。
function selectCatalogChapter(chapter: Record<string, unknown>): void {
  const targetChapterId = Number(chapter.id);
  if (!bookId.value || !targetChapterId) return;
  showCatalog.value = false;
  if (targetChapterId === currentChapterId.value) return;
  void syncReadingProgress(true);
  void load(bookId.value, targetChapterId);
}

// openSettings：打开设置弹层。
function openSettings(): void {
  settingsKey.value += 1;
  showSettings.value = true;
  showChrome.value = true;
}

// toggleNight：切换日间和夜间阅读模式。
function toggleNight(): void {
  nightMode.value = !nightMode.value;
  theme.value = nightMode.value ? 'dark' : 'beige';
}

// updateLineHeightLevel：更新阅读行距档位。
function updateLineHeightLevel(value: number | string): void {
  const nextValue = Number(value);
  lineHeightLevel.value = Number.isFinite(nextValue) ? Math.min(5, Math.max(0, Math.round(nextValue))) : 3;
}

// getCurrentChapterIndex：读取当前章节在目录中的下标。
function getCurrentChapterIndex(): number {
  if (!currentChapter.value) return -1;
  return chapters.value.findIndex((chapter) => Number(chapter.id) === Number(currentChapter.value!.id));
}

// getReadProgress：按章节累计字数和当前页比例计算阅读进度。
function getReadProgress(): number {
  const index = getCurrentChapterIndex();
  const currentWordCount = Number(currentChapter.value?.word_count || normalizeContent(currentChapter.value?.content).length || 0);
  const pageRatio = contentPages.value.length ? (currentPageIndex.value + 1) / contentPages.value.length : 1;
  const currentProgress = Math.floor(currentWordCount * pageRatio);
  if (index < 0) return currentProgress;
  return chapters.value
    .slice(0, index)
    .reduce((sum, chapter) => sum + Number(chapter.word_count || 0), 0) + currentProgress;
}

// syncReadingProgress：同步当前阅读进度，未登录时静默跳过。
async function syncReadingProgress(force = false): Promise<void> {
  if (!getToken() || !bookId.value || !currentChapter.value) return;
  const chapterId = Number(currentChapter.value.id);
  const progressKey = `${chapterId}-${currentPageIndex.value}`;
  if (!force && lastSavedChapterId.value === progressKey) return;
  lastSavedChapterId.value = progressKey;
  const progress = getReadProgress();
  try {
    await bookshelfApi.add({ bookId: bookId.value, chapterId, progress });
    await bookshelfApi.progress(bookId.value, { chapterId, progress });
  } catch {
    // 阅读进度同步失败时不影响正文阅读。
  }
}

watch([fontSize, lineHeightLevel], () => {
  void nextTick(() => rebuildPages(true));
});

onLoad((opt) => {
  initScreenInfo();
  const currentBookId = Number(opt?.bookId);
  const chapterId = Number(opt?.chapterId);
  if (currentBookId && chapterId) void load(currentBookId, chapterId);
});
onResize(() => {
  initScreenInfo();
  void nextTick(() => rebuildPages(true));
});
onHide(() => void syncReadingProgress(true));
onUnload(() => void syncReadingProgress(true));
</script>

<template>
  <view class="reader" :style="{ background: themeStyles.bg, color: themeStyles.fg }">
    <view v-show="showChrome" class="reader__nav" :style="readerNavStyle">
      <up-icon name="arrow-left" size="22" :color="themeStyles.fg" @click="back" />
      <text class="reader__title">{{ currentChapter?.title || '加载中' }}</text>
      <up-icon name="setting" size="22" :color="themeStyles.fg" @click="openSettings" />
    </view>

    <view class="reader__content" :style="readerContentStyle" @tap="onReadTap">
      <view v-if="loading && !currentPageText" class="reader__loading">
        <up-loading-icon text="加载中" />
      </view>
      <view v-else class="reader__page">
        <text v-if="currentPageIndex === 0" class="reader__chapter-title">{{ currentChapter?.title }}</text>
        <text class="reader__body" :style="{ fontSize: fontSize + 'rpx', lineHeight: safeLineHeight }">{{ currentPageText }}</text>
      </view>
      <view class="reader__page-footer" :style="readerPageFooterStyle">
        <text>{{ pageLabel }}</text>
      </view>
    </view>

    <view v-show="showChrome" class="reader__bar" :style="readerBarStyle">
      <view class="reader__tool" @tap="prevChapter">
        <up-icon name="arrow-leftward" size="20" :color="themeStyles.fg" />
        <text>上一章</text>
      </view>
      <view class="reader__tool" @tap="openCatalog">
        <up-icon name="list" size="20" :color="themeStyles.fg" />
        <text>目录</text>
      </view>
      <view class="reader__tool" @tap="toggleNight">
        <up-icon :name="nightModeIcon" size="22" :color="themeStyles.fg" />
        <text>{{ nightMode ? '日间' : '夜间' }}</text>
      </view>
      <view class="reader__tool" @tap="openSettings">
        <up-icon name="setting" size="20" :color="themeStyles.fg" />
        <text>设置</text>
      </view>
      <view class="reader__tool" @tap="nextChapter">
        <up-icon name="arrow-rightward" size="20" :color="themeStyles.fg" />
        <text>下一章</text>
      </view>
    </view>

    <up-popup :show="showCatalog" mode="left" :round="0" @close="showCatalog = false">
      <view class="reader__catalog" :style="{ background: themeStyles.paper, color: themeStyles.fg }">
        <view class="reader__catalog-head">
          <view class="reader__catalog-title-wrap">
            <text class="reader__catalog-title">目录</text>
            <text class="reader__catalog-count">共{{ chapters.length }}章</text>
          </view>
          <up-icon name="close" size="20" :color="themeStyles.fg" @click="showCatalog = false" />
        </view>

        <view v-if="catalogLoading" class="reader__catalog-empty">
          <up-loading-icon text="目录加载中" />
        </view>
        <scroll-view
          v-else-if="chapters.length"
          scroll-y
          class="reader__catalog-list"
          :scroll-into-view="currentCatalogAnchor"
          scroll-with-animation
        >
          <view
            v-for="chapter in chapters"
            :id="`catalog-chapter-${Number(chapter.id)}`"
            :key="String(chapter.id)"
            :class="['reader__catalog-item', Number(chapter.id) === currentChapterId && 'reader__catalog-item--active']"
            @tap="selectCatalogChapter(chapter)"
          >
            <text class="reader__catalog-item-title">{{ chapter.title || '未命名章节' }}</text>
            <text v-if="Number(chapter.id) === currentChapterId" class="reader__catalog-item-current">阅读中</text>
          </view>
        </scroll-view>
        <view v-else class="reader__catalog-empty">暂无章节</view>
      </view>
    </up-popup>

    <up-popup :show="showSettings" mode="bottom" round="12" @close="showSettings = false">
      <view v-if="showSettings" :key="settingsKey" class="reader__settings">
        <view class="reader__set-row">
          <text class="reader__set-label">字号</text>
          <up-slider v-model="fontSize" :min="24" :max="44" :step="2" :block-size="28" active-color="#111827" inactive-color="#d9dde5" />
          <text class="reader__set-value">{{ fontSize }}</text>
        </view>

        <view class="reader__set-row">
          <text class="reader__set-label">行距</text>
          <up-slider :model-value="lineHeightLevel" :min="0" :max="5" :step="1" :block-size="28" active-color="#111827" inactive-color="#d9dde5" @update:modelValue="updateLineHeightLevel" />
          <text class="reader__set-value">{{ lineHeightText }}</text>
        </view>

        <view class="reader__theme-row">
          <text class="reader__set-label">主题</text>
          <view class="reader__themes">
            <view
              v-for="item in themes"
              :key="item.key"
              :class="['theme', theme === item.key && 'theme--active']"
              :style="{ background: item.color }"
              @tap="theme = item.key"
            ></view>
          </view>
        </view>
      </view>
    </up-popup>
  </view>
</template>

<style scoped lang="scss">
// $reader-content-top-padding：阅读正文顶部留白，给自定义导航栏和微信胶囊区域预留空间。
$reader-content-top-padding: 176rpx;
// $reader-content-bottom-padding：阅读正文底部留白，避免正文压到底部工具栏。
$reader-content-bottom-padding: 154rpx;

.reader {
  height: 100vh;
  overflow: hidden;
  display: flex;
  flex-direction: column;
}

.reader__nav {
  position: fixed;
  left: 0;
  right: 0;
  top: 0;
  z-index: 5;
  padding: 78rpx 30rpx 20rpx;
  box-sizing: border-box;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 20rpx;
}

.reader__title {
  flex: 1;
  text-align: center;
  font-size: 30rpx;
  font-weight: 600;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.reader__content {
  position: fixed;
  left: 0;
  right: 0;
  top: 0;
  bottom: 0;
  padding: $reader-content-top-padding 36rpx $reader-content-bottom-padding;
  box-sizing: border-box;
}

.reader__page {
  height: 100%;
  overflow: hidden;
}

.reader__chapter-title {
  display: block;
  font-size: 36rpx;
  font-weight: 800;
  margin-bottom: 34rpx;
}

.reader__body {
  display: block;
  white-space: pre-wrap;
  letter-spacing: 0;
  word-break: break-word;
}

.reader__page-footer {
  position: absolute;
  left: 36rpx;
  right: 36rpx;
  bottom: 116rpx;
  display: flex;
  justify-content: flex-end;
  color: rgba(90, 80, 65, 0.58);
  font-size: 22rpx;
}

.reader__loading {
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
}

.reader__bar {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  z-index: 8;
  padding: 18rpx 20rpx calc(18rpx + env(safe-area-inset-bottom));
  box-sizing: border-box;
  display: grid;
  grid-template-columns: repeat(5, 1fr);
  box-shadow: 0 -10rpx 30rpx rgba(17, 24, 39, 0.08);
}

.reader__tool {
  min-width: 0;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8rpx;
  font-size: 22rpx;
}

.reader__catalog {
  width: 620rpx;
  height: 100vh;
  box-sizing: border-box;
  padding: 72rpx 0 calc(28rpx + env(safe-area-inset-bottom));
  display: flex;
  flex-direction: column;
}

.reader__catalog-head {
  flex-shrink: 0;
  padding: 0 28rpx 22rpx;
  display: flex;
  align-items: center;
  justify-content: space-between;
  border-bottom: 1rpx solid rgba(120, 110, 96, 0.16);
}

.reader__catalog-title-wrap {
  min-width: 0;
}

.reader__catalog-title {
  display: block;
  font-size: 34rpx;
  font-weight: 800;
}

.reader__catalog-count {
  display: block;
  margin-top: 8rpx;
  color: rgba(90, 80, 65, 0.58);
  font-size: 23rpx;
}

.reader__catalog-list {
  flex: 1;
  min-height: 0;
}

.reader__catalog-item {
  min-height: 92rpx;
  padding: 0 28rpx;
  display: flex;
  align-items: center;
  gap: 16rpx;
  border-bottom: 1rpx solid rgba(120, 110, 96, 0.1);
}

.reader__catalog-item--active {
  background: rgba(214, 155, 69, 0.14);
}

.reader__catalog-item-title {
  flex: 1;
  min-width: 0;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  font-size: 28rpx;
  font-weight: 600;
}

.reader__catalog-item-current {
  flex-shrink: 0;
  color: #d69b45;
  font-size: 22rpx;
  font-weight: 700;
}

.reader__catalog-empty {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  color: rgba(90, 80, 65, 0.58);
  font-size: 26rpx;
}

.reader__settings {
  padding: 32rpx 28rpx 48rpx;
  background: #fff;
}

.reader__set-row,
.reader__theme-row {
  display: grid;
  grid-template-columns: 80rpx 1fr 84rpx;
  align-items: center;
  gap: 16rpx;
  padding: 14rpx 0;
}

.reader__theme-row {
  grid-template-columns: 80rpx 1fr;
}

.reader__set-label,
.reader__set-value {
  color: #5f6775;
  font-size: 26rpx;
}

.reader__themes {
  display: flex;
  gap: 18rpx;
}

.theme {
  width: 56rpx;
  height: 56rpx;
  border-radius: 50%;
  border: 2rpx solid #d8dce3;
}

.theme--active {
  border-color: #111827;
  box-shadow: 0 0 0 4rpx rgba(17, 24, 39, 0.12);
}
</style>
