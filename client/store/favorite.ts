import { defineStore } from 'pinia';
import { ref } from 'vue';
import { favoriteApi } from '@/api/index';

export const useFavoriteStore = defineStore('favorite', () => {
  // list：当前登录用户的收藏小说列表。
  const list = ref<Array<Record<string, unknown>>>([]);

  // fetch：从后端加载收藏列表。
  async function fetch(): Promise<void> {
    list.value = (await favoriteApi.list()) as Array<Record<string, unknown>>;
  }

  // add：收藏指定小说并刷新本地列表。
  async function add(bookId: number): Promise<void> {
    await favoriteApi.add(bookId);
    await fetch();
  }

  // remove：取消收藏指定小说并同步本地列表。
  async function remove(bookId: number): Promise<void> {
    await favoriteApi.remove(bookId);
    list.value = list.value.filter((item) => Number(item.book_id) !== bookId);
  }

  // isFavorite：判断指定小说是否已收藏。
  function isFavorite(bookId: number): boolean {
    return list.value.some((item) => Number(item.book_id) === bookId);
  }

  return { list, fetch, add, remove, isFavorite };
});
