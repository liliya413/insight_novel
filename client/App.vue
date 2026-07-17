<script setup lang="ts">
import { onLaunch, onShow } from '@dcloudio/uni-app';

onLaunch(() => {
  // eslint-disable-next-line no-console
  console.log('[App] launched');
});
onShow(() => {
  // eslint-disable-next-line no-console
  console.log('[App] shown');
});
</script>

<style lang="scss">
@import '@/styles/mixins.scss';

page {
  background: #f6f7fb;
  color: #161b22;
  font-size: 28rpx;
  font-family: -apple-system, BlinkMacSystemFont, 'Helvetica Neue', Helvetica, Arial, sans-serif;
}
view, text, scroll-view, button, input { box-sizing: border-box; }
button { margin: 0; }
.container { padding: 24rpx; }
.box-border { box-sizing: border-box; }
.u-reset-button {
  padding: 0;
  background: transparent;
  border: 0;
  line-height: inherit;
}
.u-reset-button::after { border: 0; }
</style>
