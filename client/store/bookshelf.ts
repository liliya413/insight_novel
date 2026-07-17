import { defineStore } from 'pinia';
import { ref } from 'vue';
import { bookshelfApi } from '@/api/index';

export const useBookshelfStore = defineStore('bookshelf', () => {
  const list = ref<Array<Record<string, unknown>>>([]);

  async function fetch(): Promise<void> {
    list.value = (await bookshelfApi.list()) as Array<Record<string, unknown>>;
  }

  async function add(bookId: number, chapterId?: number): Promise<void> {
    await bookshelfApi.add({ bookId, chapterId });
    await fetch();
  }

  async function remove(bookId: number): Promise<void> {
    await bookshelfApi.remove(bookId);
    list.value = list.value.filter((i) => Number((i as Record<string, unknown>).book_id) !== bookId);
  }

  function isOnShelf(bookId: number): boolean {
    return list.value.some((i) => Number((i as Record<string, unknown>).book_id) === bookId);
  }

  return { list, fetch, add, remove, isOnShelf };
});
