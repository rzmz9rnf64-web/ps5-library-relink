#include <pthread.h>
#include <stdlib.h>

typedef void (*cxa_dtor_fn)(void *);

struct cxa_thread_dtor {
  cxa_dtor_fn dtor;
  void *obj;
  struct cxa_thread_dtor *next;
};

static pthread_key_t cxa_thread_dtor_key;
static pthread_once_t cxa_thread_dtor_once = PTHREAD_ONCE_INIT;
static __thread struct cxa_thread_dtor *cxa_thread_dtors;

static void cxa_thread_run_dtors(void *value) {
  struct cxa_thread_dtor *node = (struct cxa_thread_dtor *)value;
  while (node) {
    struct cxa_thread_dtor *next = node->next;
    node->dtor(node->obj);
    free(node);
    node = next;
  }
}

static void cxa_thread_key_init(void) {
  (void)pthread_key_create(&cxa_thread_dtor_key, cxa_thread_run_dtors);
}

int __cxa_thread_atexit(void (*dtor)(void *), void *obj, void *dso_symbol) {
  (void)dso_symbol;
  pthread_once(&cxa_thread_dtor_once, cxa_thread_key_init);
  struct cxa_thread_dtor *node =
      (struct cxa_thread_dtor *)malloc(sizeof(*node));
  if (!node)
    return -1;
  node->dtor = dtor;
  node->obj = obj;
  node->next = cxa_thread_dtors;
  cxa_thread_dtors = node;
  (void)pthread_setspecific(cxa_thread_dtor_key, (void *)cxa_thread_dtors);
  return 0;
}
