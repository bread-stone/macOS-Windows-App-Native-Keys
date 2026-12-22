#pragma once
#include <stdint.h>
typedef struct {
    int tab;
    int caps;
    double last;
    int lastAlpha;
} RouteState;
// kind: 1 down, 2 up, 3 flags. Return 0 pass, 1 replace with F6,
// 2 emit F8, 3 suppress. Never turn a repeat into a new session.
static inline int routeKey(RouteState *s, int kind, int key, int target,
    int cmd, int other, int capsEnabled, int alpha, int repeated, double now) {
    if (key == 48 && kind != 3) {
        if (kind == 2) {
            int prev = s->tab; s->tab = 0;
            return prev ? (target ? 1 : 3) : 0;
        }
        if (!repeated) s->tab = target && cmd && !other;
        if (!s->tab) return 0;
        return target && cmd && !other ? 1 : 3;
    }
    if (key != 57 || !capsEnabled || !target || cmd || other) return 0;
    if (kind == 2) {s->caps = 0; return 3;}
    if (repeated || (kind == 1 && s->caps)) return 3;
    if (kind == 1) s->caps = 1;
    if (s->last && now-s->last < 0.085 && (kind != 3 || alpha == s->lastAlpha)) return 3;
    s->last = now; s->lastAlpha = alpha;
    return 2;
}
