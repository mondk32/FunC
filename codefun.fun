const TK_INTLIT = 1
const TK_FLOATLIT = 2
const TK_STRLIT = 3
const TK_IDENT = 4
const TK_KW = 5
const TK_OP = 6
const TK_NL = 7
const TK_INDENT = 8
const TK_DEDENT = 9
const TK_EOF = 10

const KW_LET = 1
const KW_MUT = 2
const KW_FN = 3
const KW_IF = 4
const KW_ELIF = 5
const KW_ELSE = 6
const KW_WHILE = 7
const KW_FOR = 8
const KW_IN = 9
const KW_RETURN = 10
const KW_BREAK = 11
const KW_CONTINUE = 12
const KW_PASS = 13
const KW_TRUE = 14
const KW_FALSE = 15
const KW_AND = 16
const KW_OR = 17
const KW_NOT = 18
const KW_UNSUPPORTED = 19
const KW_PERMIT = 20
const KW_STRUCT = 21
const KW_CONST = 22
const KW_LIST = 23
const KW_IMPORT = 24
const KW_ENUM = 25
const KW_MATCH = 26
const KW_TRAIT = 27
const KW_IMPL = 28
const KW_WHERE = 29

const OP_LPAREN = 1
const OP_RPAREN = 2
const OP_LBRACK = 3
const OP_RBRACK = 4
const OP_COMMA = 5
const OP_COLON = 6
const OP_ASSIGN = 7
const OP_DOTDOT = 8
const OP_ARROW = 9
const OP_PLUS = 10
const OP_MINUS = 11
const OP_STAR = 12
const OP_SLASH = 13
const OP_PERCENT = 14
const OP_EQ = 15
const OP_NE = 16
const OP_LT = 17
const OP_LE = 18
const OP_GT = 19
const OP_GE = 20
const OP_PLUSEQ = 21
const OP_MINUSEQ = 22
const OP_STAREQ = 23
const OP_SLASHEQ = 24
const OP_PERCENTEQ = 25
const OP_DOT = 26
const OP_AND = 30
const OP_OR = 31
const OP_NOT = 32
const OP_NEG = 33
const OP_AMP = 34
const OP_AMP_MUT = 35
const OP_SEMI = 36

const TY_VOID = 0
const TY_INT = 1
const TY_BOOL = 2
const TY_FLOAT = 3
const TY_STR = 4
const TY_ERR = 9
const TY_NOT_BUILTIN = 8
const TY_STRUCT_BASE = 1000
const TY_LIST_FLAG = 144115188075855872
const TY_REF_FLAG = 1152921504606846976
const TY_MREF_FLAG = 2305843009213693952
const TY_ARR_FLAG = 4611686018427387904
const TY_TP_BASE = 1125899906842624
const TY_GI_BASE = 2251799813685248
const TY_SELF = 4503599627370496

const NK_INTLIT = 1
const NK_FLOATLIT = 2
const NK_STRLIT = 3
const NK_BOOL = 4
const NK_NAME = 5
const NK_BIN = 6
const NK_UN = 7
const NK_CALL = 8
const NK_LET = 9
const NK_ASSIGN = 10
const NK_IF = 11
const NK_ELSE = 12
const NK_WHILE = 13
const NK_FOR = 14
const NK_RET = 15
const NK_BREAK = 16
const NK_CONTINUE = 17
const NK_PASS = 18
const NK_FN = 19
const NK_PARAM = 20
const NK_ARGS = 21
const NK_FIELD = 22
const NK_INDEX = 23
const NK_ADDR = 24
const NK_STRUCTLIT = 25
const NK_STRUCTDECL = 26
const NK_FIELDDECL = 27
const NK_CONSTDECL = 28
const NK_LISTLIT = 29
const NK_ARRLIT = 30
const NK_MATCH = 31
const NK_CASE = 32
const NK_GLOBALDECL = 33
const NK_DEREF = 34
const NK_TARG = 35
const NK_TPARAM = 36
const NK_GENLIT = 37
const NK_MCALL = 38
const NK_TDECL = 39
const NK_MDECL = 40
const NK_IMPLDECL = 41

struct Tok:
    k: int
    line: int
    ival: int
    sidx: int

struct Diag:
    code: str
    msg: str
    line: int
    col: int
    ln: int
    label: str
    nls: list[int]
    ncs: list[int]
    nlns: list[int]
    nts: list[str]
    help: str

struct Node:
    k: int
    sidx: int
    a: int
    b: int
    c: int
    d: int
    nx: int
    line: int
    d2: int

struct Sym:
    sidx: int
    ret: int
    params: int
    line: int
    modpfx: int
    tparams: int

struct StructDef:
    sidx: int
    fields: int
    line: int

struct ConstDef:
    sidx: int
    val: int

struct ArrDef:
    elem: int
    n: int

struct EnumDef:
    sidx: int
    first: int
    nvar: int
    line: int

struct Variant:
    en: int
    name: int
    arity: int
    t0: int
    t1: int
    t2: int
    t3: int
    f0: int
    f1: int
    f2: int
    f3: int

struct GStruct:
    sidx: int
    tparams: int
    fields: int
    line: int

struct GInst:
    gsidx: int
    args: int
    line: int

struct TDecl:
    sidx: int
    methods: int
    line: int

struct ImplDef:
    tra: int
    stru: int
    line: int

struct IMeth:
    imp: int
    sidx: int
    fnode: int
    line: int

struct MInst:
    decl: int
    tag: int
    name: int

struct Global:
    sidx: int
    ty: int
    ismut: int
    init: int
    line: int

struct Var:
    sidx: int
    ty: int
    ismut: int
    chas: int
    cval: int
    dunin: int

struct Cx:
    src: str
    pos: int
    line: int
    depth: int
    toks: list[Tok]
    strs: list[str]
    nodes: list[Node]
    syms: list[Sym]
    vars: list[Var]
    indents: list[int]
    structs: list[StructDef]
    consts: list[ConstDef]
    lists: list[int]
    arrs: list[ArrDef]
    imports: list[int]
    modpfx: int
    cur_mod: int
    out: str
    err: str
    nerr: int
    sbase: int
    cur_ret: int
    cur_line: int
    enums: list[EnumDef]
    variants: list[Variant]
    globals: list[Global]
    ext: int
    gstructs: list[GStruct]
    ginsts: list[GInst]
    minsts: list[MInst]
    gmat: list[int]
    tpnames: list[int]
    tdecls: list[TDecl]
    idefs: list[ImplDef]
    imethods: list[IMeth]
    diags: list[Diag]
    nsup: int
    prog: int
    instfn: list[int]
    gqueue: list[int]
    self_ty: int
    expect_ty: int
    permits: list[int]
    permpaths: list[int]
    permlines: list[int]
    cur_fnn: int
    mainname: str

fn new_cx(src: str) -> Cx:
    return Cx(src, 0, 1, 0, list[Tok](), list[str](), list[Node](), list[Sym](),
              list[Var](), list[int](), list[StructDef](), list[ConstDef](),
              list[int](), list[ArrDef](), list[int](), 0, 0,
              to_str(""), to_str(""), 0, 0, TY_VOID, 1,
              list[EnumDef](), list[Variant](), list[Global](), 0,
              list[GStruct](), list[GInst](), list[MInst](), list[int](),
              list[int](), list[TDecl](), list[ImplDef](), list[IMeth](),
              list[Diag](), 0, -1,
              list[int](), list[int](), -1, TY_ERR,
              list[int](), list[int](), list[int](), -1, to_str(""))

fn mknode(k: int, sidx: int, a: int, b: int, c: int, d: int, line: int) -> Node:
    return Node(k, sidx, a, b, c, d, -1, line, -1)

fn add_str(cx: &mut Cx, s: str) -> int:
    let mut i = 0
    while i < len(&cx.strs):
        if cx.strs[i] == s:
            return i
        i += 1
    push(&mut cx.strs, s)
    return len(&cx.strs) - 1

fn text(cx: &Cx, i: int) -> str:
    if i < 0 or i >= len(&cx.strs):
        return to_str("?")
    return clone(&cx.strs[i])

fn add_node(cx: &mut Cx, nd: Node) -> int:
    push(&mut cx.nodes, nd)
    return len(&cx.nodes) - 1

fn mk(cx: &mut Cx, k: int, sidx: int, a: int, b: int, c: int, d: int, line: int) -> int:
    return mk_ex(cx, k, sidx, a, b, c, d, line, -1)

fn mk_ex(cx: &mut Cx, k: int, sidx: int, a: int, b: int, c: int, d: int, line: int,
          d2: int) -> int:
    push(&mut cx.nodes, mknode(k, sidx, a, b, c, d, line))
    let i = len(&cx.nodes) - 1
    cx.nodes[i].d2 = d2
    return i

fn set_nx(cx: &mut Cx, i: int, nx: int):
    if i >= 0:
        cx.nodes[i].nx = nx

fn set_c(cx: &mut Cx, i: int, v: int):
    if i >= 0:
        cx.nodes[i].c = v

fn dg_digits(v: int) -> int:
    let mut d = 1
    let mut x = v
    while x >= 10:
        x = x / 10
        d += 1
    return d

fn dg_pad(n: int) -> str:
    let mut out = to_str("")
    let mut i = 0
    while i < n:
        out += to_str(" ")
        i += 1
    return out

fn dg_rep(ch: &str, n: int) -> str:
    let mut out = to_str("")
    let mut i = 0
    while i < n:
        out += ch
        i += 1
    return out

fn dg_line_text(src: &str, line: int) -> str:
    let n = len(src)
    let mut i = 0
    let mut ln = 1
    while ln < line and i < n:
        if char_at(src, i) == 10:
            ln += 1
        i += 1
    let st = i
    let mut j = i
    while j < n:
        if char_at(src, j) == 10:
            return substr(src, st, j)
        j += 1
    return substr(src, st, n)

fn dg_find(tx: &str, needle: &str) -> int:
    let nt = len(needle)
    if nt == 0:
        return -1
    let n = len(tx)
    let mut i = 0
    while i + nt <= n:
        if substr(tx, i, i + nt) == *needle:
            return i
        i += 1
    return -1

fn dg_needle(msg: &str) -> str:
    let n = len(msg)
    let mut i = 0
    let mut a = -1
    while i < n:
        if char_at(msg, i) == 96:
            if a < 0:
                a = i
            else:
                return substr(msg, a + 1, i)
        i += 1
    return to_str("")

fn dg_first_nb(tx: &str) -> int:
    let mut k = 0
    while k < len(tx):
        if char_at(tx, k) != 32:
            return k + 1
        k += 1
    return 1

fn dg_snip(src: &str, line: int, col: int, ln: int, label: &str, mark: &str, w: int) -> str:
    let mut out = to_str("")
    if line > 1:
        let pv = dg_line_text(src, line - 1)
        if len(pv) > 0:
            let num = to_str(line - 1)
            out += dg_pad(w - dg_digits(line - 1)) + num + to_str(" | ") + pv + to_str("\n")
    let tx = dg_line_text(src, line)
    out += dg_pad(w - dg_digits(line)) + to_str(line) + to_str(" | ") + tx + to_str("\n")
    let mut c = col
    if c < 1:
        c = dg_first_nb(&tx)
    let mut l = ln
    if l < 1:
        l = 1
    if c - 1 + l > len(tx):
        l = len(tx) - (c - 1)
    if l < 1:
        l = 1
    out += dg_pad(w + 3) + dg_pad(c - 1) + dg_rep(mark, l)
    if len(label) > 0:
        out += to_str(" ") + *label
    out += to_str("\n")
    return out

fn dg_fn_name(src: &str, before: int) -> str:
    let mut ln = before
    while ln >= 1:
        let tx = dg_line_text(src, ln)
        let i = dg_find(&tx, "fn ")
        if i >= 0:
            let mut j = i + 3
            let mut out = to_str("")
            while j < len(&tx):
                let ch = substr(&tx, j, j + 1)
                if ch == "(" or ch == "[" or ch == " ":
                    break
                out += ch
                j += 1
            return out
        ln -= 1
    return to_str("this function")

fn dg_arg_open(tx: &str, name: &str) -> int:
    let ni = dg_find(tx, name)
    if ni < 0:
        return dg_first_paren(tx)
    let mut i = ni + len(name)
    while i < len(tx):
        if char_at(tx, i) == 40:
            return i
        i += 1
    return -1

fn dg_call_arg_col(src: &str, line: int, name: &str) -> int:
    let tx = dg_line_text(src, line)
    let op = dg_arg_open(&tx, name)
    if op < 0:
        return dg_first_nb(&tx)
    let mut i = op + 1
    while i < len(&tx):
        if char_at(&tx, i) != 32:
            break
        i += 1
    return i + 1

fn dg_call_arg_len(src: &str, line: int, name: &str) -> int:
    let tx = dg_line_text(src, line)
    let op = dg_arg_open(&tx, name)
    if op < 0:
        return 1
    let mut i = op + 1
    while i < len(&tx):
        if char_at(&tx, i) != 32:
            break
        i += 1
    let mut j = i
    while j < len(&tx):
        let c = char_at(&tx, j)
        if c == 44 or c == 41:
            break
        j += 1
    let mut e = j
    while e > i:
        if char_at(&tx, e - 1) != 32:
            break
        e -= 1
    if e <= i:
        return 1
    return e - i

fn dg_first_arg_text(src: &str, line: int) -> str:
    let tx = dg_line_text(src, line)
    let op = dg_first_paren(&tx)
    if op < 0:
        return to_str("")
    let mut i = op + 1
    while i < len(&tx):
        if char_at(&tx, i) != 32:
            break
        i += 1
    let mut j = i
    while j < len(&tx):
        let c = char_at(&tx, j)
        if c == 44 or c == 41:
            break
        j += 1
    let mut e = j
    while e > i:
        if char_at(&tx, e - 1) != 32:
            break
        e -= 1
    if e <= i:
        return to_str("")
    return substr(&tx, i, e)

fn dg_column(tx: &str, byte: int) -> int:
    let mut col = 1
    let mut i = 0
    if len(tx) >= 3:
        if char_at(tx, 0) == 239 and char_at(tx, 1) == 187 and char_at(tx, 2) == 191:
            i = 3
    while i < byte:
        let c = char_at(tx, i)
        if c < 128 or c >= 192:
            col += 1
        i += 1
    return col

fn dg_find_col_from(src: &str, line: int, needle: &str, from: int) -> int:
    let tx = dg_line_text(src, line)
    let mut i = from - 1
    if i < 0:
        i = 0
    while i + len(needle) <= len(&tx):
        if substr(&tx, i, i + len(needle)) == *needle:
            return dg_column(&tx, i)
        i += 1
    return -1

fn ffi_spec_kind(s: &str) -> int:
    let n = len(s)
    if n == 0 or n > 200:
        return 0
    let c0 = char_at(s, 0)
    if c0 == 45 or c0 == 47 or c0 == 46:
        return 0
    if dg_find(s, "..") >= 0 or dg_find(s, "//") >= 0:
        return 0
    let mut i = 0
    while i < n:
        let u = char_at(s, i)
        if not ((u >= 97 and u <= 122) or (u >= 65 and u <= 90) or (u >= 48 and u <= 57)
                or u == 95 or u == 46 or u == 43 or u == 45 or u == 47):
            return 0
        i += 1
    if n > 2 and char_at(s, n - 2) == 46:
        let lc = char_at(s, n - 1)
        if lc == 99 or lc == 111 or lc == 97:
            return 2
    if dg_find(s, "/") >= 0:
        return 0
    return 1

fn all_slash(s: &str) -> bool:
    let mut i = 0
    while i < len(s):
        if char_at(s, i) != 47:
            return false
        i += 1
    return true


fn name_distance(a: &str, b: &str) -> int:
    let na = len(a)
    let nb = len(b)
    if na > 128 or nb > 128:
        return 999
    let cols = nb + 1
    let mut d = list[int]()
    let mut i = 0
    while i <= na:
        let mut j = 0
        while j <= nb:
            push(&mut d, 0)
            j += 1
        i += 1
    i = 0
    while i <= na:
        d[i * cols] = i
        i += 1
    let mut j0 = 0
    while j0 <= nb:
        d[j0] = j0
        j0 += 1
    i = 1
    while i <= na:
        j0 = 1
        while j0 <= nb:
            let mut sub = d[(i - 1) * cols + j0 - 1]
            if char_at(a, i - 1) != char_at(b, j0 - 1):
                sub += 1
            let del = d[(i - 1) * cols + j0] + 1
            let ins = d[i * cols + j0 - 1] + 1
            let mut best = sub
            if del < best:
                best = del
            if ins < best:
                best = ins
            if i > 1 and j0 > 1:
                if char_at(a, i - 1) == char_at(b, j0 - 2):
                    if char_at(a, i - 2) == char_at(b, j0 - 1):
                        let sw = d[(i - 2) * cols + j0 - 2] + 1
                        if sw < best:
                            best = sw
            d[i * cols + j0] = best
            j0 += 1
        i += 1
    return d[na * cols + nb]

fn suggest_pick(cx: &Cx, needle: &str, kind: int) -> str:
    if len(needle) < 3:
        return to_str("")
    let mut names = list[str]()
    if kind == 1:
        push(&mut names, to_str("int"))
        push(&mut names, to_str("float"))
        push(&mut names, to_str("bool"))
        push(&mut names, to_str("str"))
        let mut i = 0
        while i < len(&cx.structs):
            push(&mut names, text(cx, cx.structs[i].sidx))
            i += 1
    elif kind == 0:
        let mut i = 0
        while i < len(&cx.vars):
            push(&mut names, text(cx, cx.vars[i].sidx))
            i += 1
        i = 0
        while i < len(&cx.consts):
            push(&mut names, text(cx, cx.consts[i].sidx))
            i += 1
    else:
        let mut i = 0
        while i < len(&cx.syms):
            push(&mut names, text(cx, cx.syms[i].sidx))
            i += 1
        push(&mut names, to_str("print"))
        push(&mut names, to_str("len"))
        push(&mut names, to_str("push"))
        push(&mut names, to_str("pop"))
        push(&mut names, to_str("clear"))
        push(&mut names, to_str("clone"))
        push(&mut names, to_str("to_str"))
        push(&mut names, to_str("to_float"))
        push(&mut names, to_str("to_int"))
        push(&mut names, to_str("sqrt"))
        push(&mut names, to_str("abs"))
        push(&mut names, to_str("fabs"))
        push(&mut names, to_str("min"))
        push(&mut names, to_str("max"))
        push(&mut names, to_str("wrap_add"))
        push(&mut names, to_str("wrap_sub"))
        push(&mut names, to_str("wrap_mul"))
        push(&mut names, to_str("char_at"))
        push(&mut names, to_str("substr"))
        push(&mut names, to_str("assert"))
        push(&mut names, to_str("read_file"))
        push(&mut names, to_str("write_file"))
    let mut best = 99
    let mut ties = 0
    let mut pick = to_str("")
    let mut k = 0
    while k < len(&names):
        if names[k] != *needle:
            let dd = name_distance(needle, &names[k])
            if dd < best:
                best = dd
                pick = clone(&names[k])
                ties = 1
            elif dd == best:
                ties += 1
        k += 1
    if best <= 1 and ties == 1:
        return pick
    return to_str("")

fn suggest_fields(cx: &Cx, needle: &str, si: int, avail: &str) -> str:
    if len(needle) < 3:
        return clone(avail)
    let mut names = list[str]()
    let mut fp = cx.structs[si].fields
    while fp >= 0:
        push(&mut names, text(cx, cx.nodes[fp].sidx))
        fp = cx.nodes[fp].nx
    let mut best = 99
    let mut ties = 0
    let mut pick = to_str("")
    let mut k = 0
    while k < len(&names):
        if names[k] != *needle:
            let dd = name_distance(needle, &names[k])
            if dd < best:
                best = dd
                pick = clone(&names[k])
                ties = 1
            elif dd == best:
                ties += 1
        k += 1
    if best <= 1 and ties == 1:
        return to_str("did you mean `") + pick + to_str("`?")
    return clone(avail)

fn suggest_help(cx: &Cx, needle: &str, kind: int) -> str:
    let pk = suggest_pick(cx, needle, kind)
    if len(&pk) == 0:
        return to_str("")
    return to_str("did you mean `") + pk + to_str("`?")

fn base_name(nm: &str) -> str:
    let i = dg_find(nm, "__")
    if i < 0:
        return clone(nm)
    return substr(nm, 0, i)

fn dg_var_col(src: &str, line: int, nm: &str) -> int:
    let tx = dg_line_text(src, line)
    let mut frm = 0
    let lm = dg_find(&tx, "let mut ")
    if lm >= 0:
        frm = lm + 8
    else:
        let l0 = dg_find(&tx, "let ")
        if l0 >= 0:
            frm = l0 + 4
    let mut i = frm
    while i + len(nm) <= len(&tx):
        if substr(&tx, i, i + len(nm)) == *nm:
            return i + 1
        i += 1
    return dg_name_col(src, line, nm)

fn dg_kw_col(src: &str, line: int, kw: &str) -> int:
    let tx = dg_line_text(src, line)
    let i = dg_find(&tx, kw)
    if i < 0:
        return dg_first_nb(&tx)
    let mut c = i + len(kw) + 1
    while c <= len(&tx):
        if char_at(&tx, c - 1) != 32:
            return c
        c += 1
    return c

fn dg_dup_def(cx: &mut Cx, line: int, first: int, code: str, msg: str, kw: str, nm: str):
    let c0 = dg_kw_col(&cx.src, line, &kw)
    let n = len(&nm)
    let lab = to_str("duplicate definition")
    err_span(cx, line, code, msg, c0, n, lab, to_str(""))
    if first > 0:
        let fc = dg_kw_col(&cx.src, first, &kw)
        let mut nt = to_str("first defined here")
        diag_note(cx, first, fc, n, nt)

fn dg_fn_col(src: &str, line: int) -> int:
    let tx = dg_line_text(src, line)
    let i = dg_find(&tx, "fn ")
    if i < 0:
        return dg_first_nb(&tx)
    let mut c = i + 4
    while c <= len(&tx):
        if char_at(&tx, c - 1) != 32:
            return c
        c += 1
    return c

fn is_postfix_ch(t: &str, i: int) -> bool:
    if is_idch(char_at(t, i)) == true:
        return true
    if char_at(t, i) == 91:
        return true
    if char_at(t, i) == 93:
        return true
    if char_at(t, i) == 46:
        return true
    if char_at(t, i) == 95:
        return true
    return false

fn is_idch(c: int) -> bool:
    if c >= 97 and c <= 122:
        return true
    if c >= 65 and c <= 90:
        return true
    if c >= 48 and c <= 57:
        return true
    if c == 95:
        return true
    return false

fn dg_find_id(t: &str, name: &str) -> int:
    let nl = len(name)
    if nl == 0:
        return -1
    let mut i = 0
    while i + nl <= len(t):
        if substr(t, i, i + nl) == *name:
            let mut ok = 1
            if i > 0:
                if is_idch(char_at(t, i - 1)) == true:
                    ok = 0
            if i + nl < len(t):
                if is_idch(char_at(t, i + nl)) == true:
                    ok = 0
            if ok == 1:
                return i
        i += 1
    return -1

fn lt_find_from(t: &str, nd: &str, from: int) -> int:
    let nt = len(nd)
    if nt == 0:
        return -1
    let mut i = from
    if i < 0:
        i = 0
    while i + nt <= len(t):
        if substr(t, i, i + nt) == *nd:
            return i
        i += 1
    return -1

fn dg_last_col(src: &str, line: int, name: &str) -> int:
    let tx = dg_line_text(src, line)
    let mut best = -1
    let mut i = 0
    while i + len(name) <= len(&tx):
        if substr(&tx, i, i + len(name)) == *name:
            best = i
        i += 1
    if best >= 0:
        return dg_column(&tx, best)
    return dg_first_nb(&tx)

fn dg_find_col(src: &str, line: int, needle: &str) -> int:
    let tx = dg_line_text(src, line)
    let i = dg_find(&tx, needle)
    if i >= 0:
        return dg_column(&tx, i)
    return dg_first_nb(&tx)

fn dg_span_col(src: &str, line: int, msg: &str) -> int:
    let tx = dg_line_text(src, line)
    let nd = dg_needle(msg)
    let i = dg_find(&tx, &nd)
    if i >= 0:
        return dg_column(&tx, i)
    return dg_first_nb(&tx)

fn dg_span_len(src: &str, line: int, msg: &str) -> int:
    let nd = dg_needle(msg)
    if len(nd) == 0:
        return 1
    let tx = dg_line_text(src, line)
    if dg_find(&tx, &nd) >= 0:
        return len(nd)
    return 1

fn dg_name_col(src: &str, line: int, name: &str) -> int:
    let tx = dg_line_text(src, line)
    let i = dg_find(&tx, name)
    if i >= 0:
        return i + 1
    return dg_first_nb(&tx)

fn dg_arg_line(src: &str, name: &str, from: int) -> int:
    let mut ln = from + 1
    let l1 = to_str("(") + clone(name) + to_str(")")
    let l2 = to_str(", ") + clone(name) + to_str(")")
    let l3 = to_str("(") + clone(name) + to_str(",")
    let l4 = to_str(", ") + clone(name) + to_str(",")
    while ln <= 100000:
        let tx = dg_line_text(src, ln)
        if len(&tx) == 0:
            let nx = dg_line_text(src, ln + 1)
            if len(&nx) == 0:
                return -1
        if dg_find(&tx, &l1) >= 0 or dg_find(&tx, &l2) >= 0 or dg_find(&tx, &l3) >= 0 or dg_find(&tx, &l4) >= 0:
            return ln
        ln += 1
    return -1

fn dg_arg_col(src: &str, line: int, name: &str) -> int:
    let tx = dg_line_text(src, line)
    let p1 = to_str("(") + clone(name) + to_str(")")
    let i1 = dg_find(&tx, &p1)
    if i1 >= 0:
        return i1 + 2
    let p2 = to_str(", ") + clone(name) + to_str(")")
    let i2 = dg_find(&tx, &p2)
    if i2 >= 0:
        return i2 + 3
    let p3 = name + to_str(")")
    let i3 = dg_find(&tx, &p3)
    if i3 >= 0:
        return i3 + 1
    let p4 = to_str("(") + clone(name) + to_str(",")
    let i4 = dg_find(&tx, &p4)
    if i4 >= 0:
        return i4 + 2
    let p5 = to_str(", ") + clone(name) + to_str(",")
    let i5 = dg_find(&tx, &p5)
    if i5 >= 0:
        return i5 + 3
    return dg_last_col(src, line, name)

fn err_span(cx: &mut Cx, line: int, code: str, msg: str, col: int, ln: int, label: str, help: str):
    if dg_dup(cx, line, &code, &msg) == 1:
        return
    push(&mut cx.diags, Diag(code, msg, line, col, ln, label, list[int](), list[int](), list[int](), list[str](), help))
    cx.nerr += 1

fn dg_param_col(src: &str, line: int, name: &str) -> int:
    let tx = dg_line_text(src, line)
    let p1 = to_str("(") + clone(name) + to_str(":")
    let i1 = dg_find(&tx, &p1)
    if i1 >= 0:
        return i1 + 2
    let p2 = to_str(", ") + clone(name) + to_str(":")
    let i2 = dg_find(&tx, &p2)
    if i2 >= 0:
        return i2 + 3
    let p3 = to_str(" ") + name + to_str(":")
    let i3 = dg_find(&tx, &p3)
    if i3 >= 0:
        return i3 + 2
    return dg_first_nb(&tx)

fn dg_name_line(src: &str, name: &str, before: int) -> int:
    let mut ln = before - 1
    while ln >= 1:
        let tx = dg_line_text(src, ln)
        if dg_find(&tx, name) >= 0:
            return ln
        ln -= 1
    return -1

fn dg_let_line(src: &str, name: &str, before: int) -> int:
    let pat = to_str("let ") + clone(name)
    let mut ln = before - 1
    while ln >= 1:
        let tx = dg_line_text(src, ln)
        if dg_find(&tx, &pat) >= 0:
            return ln
        ln -= 1
    return -1

fn dg_text_at(src: &str, line: int, col: int, ln: int) -> str:
    let tx = dg_line_text(src, line)
    let a = col - 1
    if a < 0 or a >= len(tx):
        return to_str("")
    let mut b = a + ln
    if b > len(tx):
        b = len(tx)
    return substr(&tx, a, b)

fn dg_eq_pos(tx: &str) -> int:
    let mut i = 0
    while i < len(tx):
        if char_at(tx, i) == 61:
            return i
        i += 1
    return -1

fn dg_last_comma(tx: &str) -> int:
    let mut i = 0
    let mut r = -1
    while i < len(tx):
        if char_at(tx, i) == 44:
            r = i
        i += 1
    return r

fn dg_close_paren(tx: &str) -> int:
    let mut i = len(tx) - 1
    while i >= 0:
        if char_at(tx, i) == 41:
            return i
        i -= 1
    return -1

fn dg_first_paren(tx: &str) -> int:
    let mut i = 0
    while i < len(tx):
        if char_at(tx, i) == 40:
            return i
        i += 1
    return -1

fn dg_match_paren(tx: &str, open: int) -> int:
    let mut d = 0
    let mut i = open
    while i < len(tx):
        let c = char_at(tx, i)
        if c == 40:
            d += 1
        elif c == 41:
            d -= 1
            if d == 0:
                return i
        i += 1
    return -1

fn dg_span2_col(src: &str, line: int, msg: &str, mode: int) -> int:
    let tx = dg_line_text(src, line)
    if mode == 2:
        let ep = dg_eq_pos(&tx)
        if ep >= 0:
            let mut c = ep + 2
            while c <= len(tx):
                if char_at(tx, c - 1) != 32:
                    return c
                c += 1
    if mode == 3:
        let cp = dg_last_comma(&tx)
        if cp >= 0:
            let mut c = cp + 2
            while c <= len(tx):
                if char_at(tx, c - 1) != 32:
                    return c
                c += 1
    if mode == 5:
        let op = dg_first_paren(&tx)
        if op >= 0:
            let mut c = op + 2
            while c <= len(tx):
                if char_at(tx, c - 1) != 32:
                    return c
                c += 1
    let nd = dg_needle(msg)
    let i = dg_find(&tx, &nd)
    if i >= 0:
        return i + 1
    return dg_first_nb(&tx)

fn dg_end_of_arg(tx: &str, c: int) -> int:
    let cp = dg_close_paren(tx)
    if cp >= c - 1:
        return cp
    let mut i = len(tx) - 1
    while i >= 0:
        if char_at(tx, i) == 93:
            return i
        i -= 1
    return len(tx)

fn dg_span2_len(src: &str, line: int, msg: &str, mode: int) -> int:
    let tx = dg_line_text(src, line)
    let c = dg_span2_col(src, line, msg, mode)
    if mode == 2:
        if c - 1 < len(tx):
            return len(tx) - (c - 1)
        return 1
    if mode == 3:
        let e = dg_end_of_arg(&tx, c)
        if e > c - 1:
            return e - (c - 1)
        return 1
    if mode == 5:
        let e = dg_close_paren(&tx)
        if e > c - 1:
            return e - (c - 1)
        return 1
    let nd = dg_needle(msg)
    if len(nd) == 0:
        return 1
    let i = c - 1
    if mode == 1:
        let oe = i + len(nd)
        if oe < len(tx):
            if char_at(tx, oe) == 40:
                let ce = dg_match_paren(&tx, oe)
                if ce >= 0:
                    return ce - i + 1
    return len(nd)

fn err_mismatch(cx: &mut Cx, line: int, want: str, got: str, mode: int, hk: int):
    let mut msg = to_str("mismatched types: expected `") + clone(&want) + to_str("`, found `")
    msg += got + to_str("`")
    let cd = to_str("0101")
    if dg_dup(cx, line, &cd, &msg) == 1:
        return
    let mut label = to_str("expected `") + want + to_str("`, found `")
    label += got + to_str("`")
    let c0 = dg_span2_col(&cx.src, line, &msg, mode)
    let l0 = dg_span2_len(&cx.src, line, &msg, mode)
    let txt = dg_text_at(&cx.src, line, c0, l0)
    let mut help = to_str("")
    if hk == 1:
        help = to_str("borrow the value instead: `&") + txt + to_str("`")
    elif hk == 2:
        help = to_str("dereference the reference with `*") + txt + to_str("`")
    elif hk == 3:
        help = to_str("convert explicitly with `to_float(") + txt + to_str(")`")
    elif hk == 4:
        help = to_str("convert explicitly with `to_int(") + txt + to_str(")`")
    elif hk == 5:
        help = to_str("conditions must be `bool`; compare explicitly, e.g. `x != 0`")
    push(&mut cx.diags, Diag(to_str("0101"), msg, line, c0, l0, label, list[int](), list[int](), list[int](), list[str](), help))
    cx.nerr += 1

fn err_mismatch_pos(cx: &mut Cx, line: int, want: str, got: str, c0: int, l0: int, hk: int):
    let mut msg = to_str("mismatched types: expected `") + clone(&want) + to_str("`, found `")
    msg += got + to_str("`")
    let cd = to_str("0101")
    if dg_dup(cx, line, &cd, &msg) == 1:
        return
    let mut label = to_str("expected `") + want + to_str("`, found `")
    label += got + to_str("`")
    let txt = dg_text_at(&cx.src, line, c0, l0)
    let mut help = to_str("")
    if hk == 1:
        help = to_str("borrow the value instead: `&") + txt + to_str("`")
    elif hk == 2:
        help = to_str("dereference the reference with `*") + txt + to_str("`")
    elif hk == 3:
        help = to_str("convert explicitly with `to_float(") + txt + to_str(")`")
    elif hk == 4:
        help = to_str("convert explicitly with `to_int(") + txt + to_str(")`")
    elif hk == 6:
        help = to_str("borrow the value instead: `&mut ") + txt + to_str("`")
    elif hk == 5:
        help = to_str("conditions must be `bool`; compare explicitly, e.g. `x != 0`")
    push(&mut cx.diags, Diag(to_str("0101"), msg, line, c0, l0, label, list[int](), list[int](), list[int](), list[str](), help))
    cx.nerr += 1

fn err_mismatch_needle(cx: &mut Cx, line: int, want: str, got: str, needle: &str, hk: int):
    let mut msg = to_str("mismatched types: expected `") + clone(&want) + to_str("`, found `")
    msg += got + to_str("`")
    let cd = to_str("0101")
    if dg_dup(cx, line, &cd, &msg) == 1:
        return
    let mut label = to_str("expected `") + want + to_str("`, found `")
    label += got + to_str("`")
    let mut c0 = dg_find_col(&cx.src, line, needle)
    let mut l0 = len(needle)
    if len(needle) == 0:
        let lt = dg_line_text(&cx.src, line)
        c0 = dg_first_nb(&lt)
        l0 = 1
    let txt = dg_text_at(&cx.src, line, c0, l0)
    let mut help = to_str("")
    if hk == 1:
        help = to_str("borrow the value instead: `&") + txt + to_str("`")
    elif hk == 2:
        help = to_str("dereference the reference with `*") + txt + to_str("`")
    elif hk == 3:
        help = to_str("convert explicitly with `to_float(") + txt + to_str(")`")
    elif hk == 4:
        help = to_str("convert explicitly with `to_int(") + txt + to_str(")`")
    elif hk == 6:
        help = to_str("borrow the value instead: `&mut ") + txt + to_str("`")
    elif hk == 5:
        help = to_str("conditions must be `bool`; compare explicitly, e.g. `x != 0`")
    push(&mut cx.diags, Diag(to_str("0101"), msg, line, c0, l0, label, list[int](), list[int](), list[int](), list[str](), help))
    cx.nerr += 1

fn is_syntax_halt(cx: &Cx) -> int:
    if len(&cx.diags) == 1:
        if cx.diags[0].code == to_str("0001"):
            return 1
    if len(&cx.diags) == 0:
        return 0
    return 0

fn dg_trunc1(cx: &mut Cx):
    let mut at = -1
    let mut i = 0
    while i < len(&cx.diags):
        if cx.diags[i].code == to_str("0001") and at < 0:
            at = i
        i += 1
    if at >= 0:
        let keep = clone(&cx.diags[at])
        cx.diags = list[Diag]()
        push(&mut cx.diags, keep)
    cx.nerr = len(&cx.diags)

fn dg_mark(cx: &Cx) -> int:
    return len(&cx.diags)

fn dg_rollback(cx: &mut Cx, mark: int):
    while len(&cx.diags) > mark:
        pop(&mut cx.diags)
    cx.nerr = len(&cx.diags)

fn dg_dup(cx: &Cx, line: int, code: &str, msg: &str) -> int:
    let mut i = 0
    while i < len(&cx.diags):
        let d = clone(&cx.diags[i])
        if d.line == line and d.code == *code:
            if d.msg == *msg:
                return 1
        i += 1
    return 0

fn diag_full(cx: &mut Cx, line: int, code: str, msg: str, label: str, help: str):
    let mut cd = code
    if len(cd) == 0:
        cd = to_str("0001")
    let mut i = 0
    let mut same = 0
    while i < len(&cx.diags):
        let d = clone(&cx.diags[i])
        if d.line == line and d.code == cd:
            if d.msg == msg:
                return
            same += 1
        i += 1
    if same >= 2 or len(&cx.diags) >= 64:
        cx.nsup += 1
        return
    let c0 = dg_span_col(&cx.src, line, &msg)
    let l0 = dg_span_len(&cx.src, line, &msg)
    push(&mut cx.diags, Diag(cd, msg, line, c0, l0, label, list[int](), list[int](), list[int](), list[str](), help))
    cx.nerr += 1

fn diag_label_set(cx: &mut Cx, text: str):
    let n = len(&cx.diags)
    if n > 0:
        cx.diags[n - 1].label = text

fn diag_help_set(cx: &mut Cx, text: str):
    let n = len(&cx.diags)
    if n > 0:
        cx.diags[n - 1].help = text

fn diag_note(cx: &mut Cx, line: int, col: int, ln: int, text: str):
    let n = len(&cx.diags)
    if n == 0 or line < 1:
        return
    if len(&cx.diags[n - 1].nts) >= 4:
        return
    let mut k = 0
    while k < len(&cx.diags[n - 1].nls):
        if cx.diags[n - 1].nls[k] == line and cx.diags[n - 1].nts[k] == text:
            return
        k += 1
    push(&mut cx.diags[n - 1].nls, line)
    push(&mut cx.diags[n - 1].ncs, col)
    push(&mut cx.diags[n - 1].nlns, ln)
    push(&mut cx.diags[n - 1].nts, text)

fn err(cx: &mut Cx, line: int, msg: str):
    diag_full(cx, line, to_str(""), msg, to_str(""), to_str(""))

fn err_syntax(cx: &mut Cx, line: int, msg: str):
    let tx = dg_line_text(&cx.src, line)
    let mut c0 = dg_first_nb(&tx)
    let mut l0 = 1
    let mut tl = to_str("")
    let m2 = clone(&msg)
    let mi = msg_find(&m2, "found ")
    if mi >= 0:
        tl = substr(&m2, mi + 6, len(&m2))
    if msg == to_str("unexpected indentation"):
        c0 = 1
    elif tl == to_str("end of line") or tl == to_str("end of file") or tl == to_str("dedent"):
        c0 = len(&tx) + 1
    elif len(&tl) > 2 and char_at(&tl, 0) == 96:
        let nd = substr(&tl, 1, len(&tl) - 1)
        c0 = dg_last_col(&cx.src, line, &nd)
        l0 = len(&nd)
    elif tl == to_str("an integer") or tl == to_str("a string") or tl == to_str("a number"):
        c0 = dg_first_nb(&tx)
    push(&mut cx.diags, Diag(to_str("0001"), clone(&msg), line, c0, l0, msg, list[int](), list[int](), list[int](), list[str](), to_str("")))
    cx.nerr += 1

fn msg_find(hay: &str, needle: &str) -> int:
    let mut i = 0
    while i + len(needle) <= len(&hay):
        if substr(&hay, i, i + len(needle)) == *needle:
            return i
        i += 1
    return -1

fn err_full(cx: &mut Cx, line: int, code: str, msg: str, label: str, help: str):
    diag_full(cx, line, code, msg, label, help)

fn err_needle(cx: &mut Cx, line: int, code: str, msg: str, needle: &str, label: str, help: str):
    if dg_dup(cx, line, &code, &msg) == 1:
        return
    let tx = dg_line_text(&cx.src, line)
    let mut c0 = dg_find(&tx, needle)
    if c0 >= 0:
        c0 += 1
    else:
        c0 = dg_first_nb(&tx)
    push(&mut cx.diags, Diag(code, msg, line, c0, len(needle), label, list[int](), list[int](), list[int](), list[str](), help))
    cx.nerr += 1

fn dg_path_start(tx: &str, i: int) -> int:
    let mut k = i
    while k > 0:
        let c = char_at(tx, k - 1)
        if (c >= 97 and c <= 122) or (c >= 65 and c <= 90) or (c >= 48 and c <= 57) or c == 95 or c == 46:
            k -= 1
        else:
            break
    return k

fn err_path(cx: &mut Cx, line: int, code: str, msg: str, needle: &str, label: str, help: str):
    if dg_dup(cx, line, &code, &msg) == 1:
        return
    let tx = dg_line_text(&cx.src, line)
    let mut c0 = dg_find(&tx, needle)
    let mut l0 = len(needle)
    if c0 >= 0:
        let st = dg_path_start(&tx, c0)
        l0 = c0 + l0 - st
        c0 = st + 1
    else:
        c0 = dg_first_nb(&tx)
    push(&mut cx.diags, Diag(code, msg, line, c0, l0, label, list[int](), list[int](), list[int](), list[str](), help))
    cx.nerr += 1

fn err_needle_call(cx: &mut Cx, line: int, code: str, msg: str, needle: &str, label: str, help: str):
    if dg_dup(cx, line, &code, &msg) == 1:
        return
    let tx = dg_line_text(&cx.src, line)
    let mut c0 = dg_find(&tx, needle)
    let mut l0 = len(needle)
    if c0 >= 0:
        c0 += 1
        let oe = c0 - 1 + l0
        if oe < len(&tx):
            if char_at(&tx, oe) == 40:
                let ce = dg_match_paren(&tx, oe)
                if ce >= 0:
                    l0 = ce - (c0 - 1) + 1
    else:
        c0 = dg_first_nb(&tx)
    push(&mut cx.diags, Diag(code, msg, line, c0, l0, label, list[int](), list[int](), list[int](), list[str](), help))
    cx.nerr += 1

fn err_at(cx: &mut Cx, line: int, code: str, msg: str, mode: int, label: str, help: str):
    if dg_dup(cx, line, &code, &msg) == 1:
        return
    let c0 = dg_span2_col(&cx.src, line, &msg, mode)
    let l0 = dg_span2_len(&cx.src, line, &msg, mode)
    push(&mut cx.diags, Diag(code, msg, line, c0, l0, label, list[int](), list[int](), list[int](), list[str](), help))
    cx.nerr += 1

fn err_mismatch_at(cx: &mut Cx, line: int, want: str, got: str, mode: int, hk: int):
    err_mismatch(cx, line, want, got, mode, hk)

fn err_code(cx: &mut Cx, line: int, code: str, msg: str):
    diag_full(cx, line, code, msg, to_str(""), to_str(""))

fn err_here(cx: &mut Cx, msg: str):
    let ln = cx.line
    err(cx, ln, msg)

fn err_name(cx: &mut Cx, line: int, head: str, name: int, tail: str):
    let nm = text(cx, name)
    err(cx, line, head + nm + tail)

fn dg_sort(cx: &mut Cx):
    let n = len(&cx.diags)
    let mut i = 1
    while i < n:
        let d = clone(&cx.diags[i])
        let mut j = i - 1
        let mut go = 1
        while go == 1 and j >= 0:
            let p = clone(&cx.diags[j])
            if p.line > d.line or (p.line == d.line and p.col > d.col):
                cx.diags[j + 1] = p
                j -= 1
            else:
                go = 0
        cx.diags[j + 1] = d
        i += 1

fn dg_render(cx: &mut Cx) -> str:
    dg_sort(cx)
    let src = clone(&cx.src)
    let caret = to_str("^")
    let tilde = to_str("~")
    let empty = to_str("")
    let mut out = to_str("")
    let n = len(&cx.diags)
    let mut i = 0
    while i < n:
        let d = clone(&cx.diags[i])
        let mut w = dg_digits(d.line)
        let mut q = 0
        while q < len(&d.nls):
            let x = dg_digits(d.nls[q])
            if x > w:
                w = x
            q += 1
        out += to_str("[") + d.code + to_str("] ") + d.msg + to_str("\n\n")
        out += dg_snip(&src, d.line, d.col, d.ln, &d.label, &caret, w)
        let mut k = 0
        while k < len(&d.nls):
            out += to_str("\n?") + d.nts[k] + to_str("?\n")
            out += dg_snip(&src, d.nls[k], d.ncs[k], d.nlns[k], &empty, &tilde, w)
            k += 1
        if len(d.help) > 0:
            out += to_str("\n>") + d.help + to_str("<\n")
        out += to_str("\n")
        i += 1
    if cx.nsup > 0:
        if cx.nsup == 1:
            out += to_str("1 more error was not shown; fix the ones above first\n")
        else:
            out += to_str(cx.nsup) + to_str(" more errors were not shown; fix the ones above first\n")
    if n == 1:
        out += to_str("1 error found, program not run\n")
    else:
        out += to_str(n) + to_str(" errors found, program not run\n")
    return out

fn has_bit(t: int, flag: int) -> bool:
    return (t / flag) % 2 == 1

fn mkref(inner: int, ismut: int) -> int:
    if ismut == 1:
        return TY_MREF_FLAG + inner
    return TY_REF_FLAG + inner

fn is_mref(t: int) -> bool:
    if t < TY_REF_FLAG:
        return false
    return has_bit(t, TY_MREF_FLAG)

fn is_ref(t: int) -> bool:
    if t < TY_REF_FLAG:
        return false
    return has_bit(t, TY_REF_FLAG) or has_bit(t, TY_MREF_FLAG)

fn ref_inner(t: int) -> int:
    if is_mref(t):
        return t - TY_MREF_FLAG
    if is_ref(t):
        return t - TY_REF_FLAG
    return t

fn mklst(elem: int) -> int:
    return TY_LIST_FLAG + elem

fn reg_list(cx: &mut Cx, elem: int) -> int:
    let lt = mklst(elem)
    let mut i = 0
    while i < len(&cx.lists):
        if cx.lists[i] == lt:
            return lt
        i += 1
    push(&mut cx.lists, lt)
    return lt

fn is_list(t: int) -> bool:
    if t < TY_LIST_FLAG:
        return false
    if t >= TY_REF_FLAG:
        return false
    return true

fn list_elem(t: int) -> int:
    return t - TY_LIST_FLAG

fn is_struct(t: int) -> bool:
    return t >= TY_STRUCT_BASE and t < 100000

fn is_arr(t: int) -> bool:
    if t < TY_ARR_FLAG:
        return false
    return has_bit(t, TY_ARR_FLAG)

fn arr_index(t: int) -> int:
    return t - TY_ARR_FLAG

fn arr_elem(cx: &Cx, t: int) -> int:
    let i = arr_index(t)
    if i < len(&cx.arrs):
        return cx.arrs[i].elem
    return TY_ERR

fn arr_len(cx: &Cx, t: int) -> int:
    let i = arr_index(t)
    if i < len(&cx.arrs):
        return cx.arrs[i].n
    return 0

fn mkarr(cx: &mut Cx, elem: int, n: int) -> int:
    let mut i = 0
    while i < len(&cx.arrs):
        if cx.arrs[i].elem == elem and cx.arrs[i].n == n:
            return TY_ARR_FLAG + i
        i += 1
    push(&mut cx.arrs, ArrDef(elem, n))
    return TY_ARR_FLAG + i

fn struct_index(t: int) -> int:
    return t - TY_STRUCT_BASE

fn deref_ty(t: int) -> int:
    if is_ref(t):
        return ref_inner(t)
    return t

fn struct_find(cx: &Cx, sidx: int) -> int:
    let mut i = 0
    while i < len(&cx.structs):
        if cx.structs[i].sidx == sidx:
            return i
        i += 1
    return -1

fn field_at(cx: &Cx, si: int, sidx_field: int) -> int:
    if si < 0 or si >= len(&cx.structs):
        return -1
    let mut f = cx.structs[si].fields
    while f >= 0:
        if cx.nodes[f].sidx == sidx_field:
            return f
        f = cx.nodes[f].nx
    return -1

fn field_find(cx: &Cx, sidx_struct: int, sidx_field: int) -> int:
    let si = struct_find(cx, sidx_struct)
    if si < 0:
        return -1
    let mut f = cx.structs[si].fields
    while f >= 0:
        if cx.nodes[f].sidx == sidx_field:
            return f
        f = cx.nodes[f].nx
    return -1

fn const_find(cx: &Cx, sidx: int) -> int:
    let mut i = 0
    while i < len(&cx.consts):
        if cx.consts[i].sidx == sidx:
            return i
        i += 1
    return -1

fn is_module(cx: &Cx, sidx: int) -> bool:
    let mut i = 0
    while i < len(&cx.imports):
        if cx.imports[i] == sidx:
            return true
        i += 1
    return false

fn qualify(cx: &mut Cx, sidx: int) -> int:
    let mp = cx.modpfx
    if mp == 0:
        return sidx
    let p = text(cx, mp)
    let n = text(cx, sidx)
    return add_str(cx, p + n)

fn const_lookup(cx: &Cx, sidx: int, modpfx: int) -> int:
    let mut i = 0
    while i < len(&cx.consts):
        if cx.consts[i].sidx == sidx:
            return i
        i += 1
    if modpfx != 0:
        let p = text(cx, modpfx)
        let n2 = text(cx, sidx)
        let want = p + n2
        let mut j = 0
        while j < len(&cx.consts):
            if text(cx, cx.consts[j].sidx) == want:
                return j
            j += 1
    return -1

fn qualified_with(cx: &mut Cx, sidx: int, pfx: int) -> int:
    if pfx == 0:
        return sidx
    let p = text(cx, pfx)
    let n = text(cx, sidx)
    return add_str(cx, p + n)

fn cname(cx: &Cx, sidx: int) -> str:
    let s = text(cx, sidx)
    let mut out = to_str("")
    let mut i = 0
    while i < len(s):
        let ch = substr(s, i, i + 1)
        if ch == ".":
            out += "_"
        else:
            out += ch
        i += 1
    return out

fn ty_name(cx: &Cx, t: int) -> str:
    if t == TY_INT:
        return to_str("int")
    if t == TY_BOOL:
        return to_str("bool")
    if t == TY_FLOAT:
        return to_str("float")
    if t == TY_STR:
        return to_str("str")
    if t == TY_VOID:
        return to_str("nothing")
    if t == TY_ERR:
        return to_str("error")
    if is_ref(t):
        if is_mref(t):
            return to_str("&mut ") + ty_name(cx, ref_inner(t))
        return to_str("&") + ty_name(cx, ref_inner(t))
    if is_struct(t):
        let si = struct_index(t)
        if si < len(&cx.structs):
            return text(cx, cx.structs[si].sidx)
        return to_str("?")
    if is_list(t):
        return to_str("list[") + ty_name(cx, list_elem(t)) + to_str("]")
    if is_arr(t):
        let en = ty_name(cx, arr_elem(cx, t))
        let an = arr_len(cx, t)
        return to_str("[") + en + to_str("; ") + to_str(an) + to_str("]")
    if is_tp(t):
        let p = tp_pos(t)
        if p < len(&cx.tpnames):
            return text(cx, cx.tpnames[p])
        return to_str("?")
    if is_ginst(t):
        let i = gi_index(t)
        if i < len(&cx.ginsts):
            let g = cx.ginsts[i]
            let mut out = text(cx, g.gsidx) + to_str("[")
            let mut a = g.args
            let mut first = 1
            while a >= 0:
                if first == 0:
                    out += to_str(", ")
                out += ty_name(cx, cx.nodes[a].a)
                first = 0
                a = cx.nodes[a].nx
            return out + to_str("]")
        return to_str("?")
    return to_str("?")

fn op_name(o: int) -> str:
    if o == OP_PLUS:
        return to_str("+")
    if o == OP_MINUS:
        return to_str("-")
    if o == OP_STAR:
        return to_str("*")
    if o == OP_SLASH:
        return to_str("/")
    if o == OP_PERCENT:
        return to_str("%")
    if o == OP_EQ:
        return to_str("==")
    if o == OP_NE:
        return to_str("!=")
    if o == OP_LT:
        return to_str("<")
    if o == OP_LE:
        return to_str("<=")
    if o == OP_GT:
        return to_str(">")
    if o == OP_GE:
        return to_str(">=")
    if o == OP_AND:
        return to_str("and")
    if o == OP_OR:
        return to_str("or")
    if o == OP_NOT:
        return to_str("not")
    if o == OP_NEG:
        return to_str("-")
    if o == OP_LPAREN:
        return to_str("(")
    if o == OP_RPAREN:
        return to_str(")")
    if o == OP_LBRACK:
        return to_str("[")
    if o == OP_RBRACK:
        return to_str("]")
    if o == OP_COMMA:
        return to_str(",")
    if o == OP_COLON:
        return to_str(":")
    if o == OP_ASSIGN:
        return to_str("=")
    if o == OP_DOTDOT:
        return to_str("..")
    if o == OP_ARROW:
        return to_str("->")
    if o == OP_DOT:
        return to_str(".")
    return to_str("?")

fn is_cmp(o: int) -> bool:
    return o == OP_EQ or o == OP_NE or o == OP_LT or o == OP_LE or o == OP_GT or o == OP_GE

fn is_assign_op(o: int) -> bool:
    return (o == OP_ASSIGN or o == OP_PLUSEQ or o == OP_MINUSEQ or o == OP_STAREQ
            or o == OP_SLASHEQ or o == OP_PERCENTEQ)

fn base_op(o: int) -> int:
    if o == OP_PLUSEQ:
        return OP_PLUS
    if o == OP_MINUSEQ:
        return OP_MINUS
    if o == OP_STAREQ:
        return OP_STAR
    if o == OP_SLASHEQ:
        return OP_SLASH
    if o == OP_PERCENTEQ:
        return OP_PERCENT
    return 0

fn chain_len(cx: &Cx, head: int) -> int:
    let mut n = 0
    let mut i = head
    while i >= 0:
        n += 1
        i = cx.nodes[i].nx
    return n

fn enum_find(cx: &Cx, sidx: int) -> int:
    let mut i = 0
    while i < len(&cx.enums):
        if cx.enums[i].sidx == sidx:
            return i
        i += 1
    return -1

fn variant_find(cx: &Cx, en: int, name: int) -> int:
    let ei = enum_find(cx, en)
    if ei < 0:
        return -1
    let ed = cx.enums[ei]
    let mut k = 0
    while k < ed.nvar:
        if cx.variants[ed.first + k].name == name:
            return ed.first + k
        k += 1
    return -1

fn variant_ty(cx: &Cx, vi: int, j: int) -> int:
    if j == 0:
        return cx.variants[vi].t0
    if j == 1:
        return cx.variants[vi].t1
    if j == 2:
        return cx.variants[vi].t2
    return cx.variants[vi].t3

fn variant_fld(cx: &Cx, vi: int, j: int) -> int:
    if j == 0:
        return cx.variants[vi].f0
    if j == 1:
        return cx.variants[vi].f1
    if j == 2:
        return cx.variants[vi].f2
    return cx.variants[vi].f3

fn global_find(cx: &Cx, sidx: int) -> int:
    let mut i = 0
    while i < len(&cx.globals):
        if cx.globals[i].sidx == sidx:
            return i
        i += 1
    return -1

fn enum_of_ty(cx: &Cx, t: int) -> int:
    if not is_struct(t):
        return -1
    let si = struct_index(t)
    if si < 0 or si >= len(&cx.structs):
        return -1
    return enum_find(cx, cx.structs[si].sidx)

fn is_tp(t: int) -> bool:
    return t >= TY_TP_BASE and t < TY_TP_BASE + 100000

fn mk_tp(pos: int) -> int:
    return TY_TP_BASE + pos

fn tp_pos(t: int) -> int:
    return t - TY_TP_BASE

fn is_ginst(t: int) -> bool:
    return t >= TY_GI_BASE and t < TY_GI_BASE + 1000000

fn mkginst(i: int) -> int:
    return TY_GI_BASE + i

fn gi_index(t: int) -> int:
    return t - TY_GI_BASE

fn has_tp(t: int) -> bool:
    if is_tp(t):
        return true
    if is_ref(t):
        return has_tp(ref_inner(t))
    if is_list(t):
        return has_tp(list_elem(t))
    return false

fn gstruct_find(cx: &Cx, sidx: int) -> int:
    let mut i = 0
    while i < len(&cx.gstructs):
        if cx.gstructs[i].sidx == sidx:
            return i
        i += 1
    return -1

fn tpname_find(cx: &Cx, sidx: int) -> int:
    let mut i = 0
    while i < len(&cx.tpnames):
        if cx.tpnames[i] == sidx:
            return i
        i += 1
    return -1

fn targ_at(cx: &Cx, head: int, i: int) -> int:
    let mut a = head
    let mut j = 0
    while a >= 0:
        if j == i:
            return cx.nodes[a].a
        j += 1
        a = cx.nodes[a].nx
    return TY_ERR

fn targs_len(cx: &Cx, head: int) -> int:
    let mut n = 0
    let mut a = head
    while a >= 0:
        n += 1
        a = cx.nodes[a].nx
    return n

fn same_args(cx: &Cx, a: int, b: int) -> bool:
    let mut x = a
    let mut y = b
    while x >= 0 and y >= 0:
        if cx.nodes[x].a != cx.nodes[y].a:
            return false
        x = cx.nodes[x].nx
        y = cx.nodes[y].nx
    return x < 0 and y < 0

fn ginst_add(cx: &mut Cx, gsidx: int, args: int, line: int) -> int:
    let mut i = 0
    while i < len(&cx.ginsts):
        let ga = cx.ginsts[i].args
        if cx.ginsts[i].gsidx == gsidx and same_args(cx, ga, args):
            return mkginst(i)
        i += 1
    push(&mut cx.ginsts, GInst(gsidx, args, line))
    push(&mut cx.gmat, -1)
    return mkginst(i)

fn inst_find(cx: &Cx, decl: int, tag: int) -> int:
    let mut i = 0
    while i < len(&cx.minsts):
        if cx.minsts[i].decl == decl and cx.minsts[i].tag == tag:
            return cx.minsts[i].name
        i += 1
    return -1

fn is_self(t: int) -> bool:
    return t == TY_SELF

fn tdecl_find(cx: &Cx, sidx: int) -> int:
    let mut i = 0
    while i < len(&cx.tdecls):
        if cx.tdecls[i].sidx == sidx:
            return i
        i += 1
    return -1

fn trait_method(cx: &Cx, ti: int, sidx: int) -> int:
    if ti < 0 or ti >= len(&cx.tdecls):
        return -1
    let mut m = cx.tdecls[ti].methods
    while m >= 0:
        if cx.nodes[m].sidx == sidx:
            return m
        m = cx.nodes[m].nx
    return -1

fn trait_impl_hint(cx: &Cx, mname: int, sname: int, out: &mut list[int]):
    let mut i = 0
    while i < len(&cx.tdecls):
        if trait_method(cx, i, mname) >= 0:
            let tr = cx.tdecls[i].sidx
            let mut j = 0
            while j < len(&cx.idefs):
                let idf = cx.idefs[j]
                if idf.tra == tr and idf.stru != sname:
                    push(out, tr)
                    push(out, idf.stru)
                    return
                j += 1
        i += 1

fn impl_find(cx: &Cx, tr: int, st: int) -> int:
    let mut i = 0
    while i < len(&cx.idefs):
        if cx.idefs[i].tra == tr and cx.idefs[i].stru == st:
            return i
        i += 1
    return -1

fn imethod_find(cx: &Cx, st: int, sidx: int) -> int:
    let mut found = -1
    let mut i = 0
    while i < len(&cx.imethods):
        if cx.imethods[i].sidx == sidx:
            let im = cx.imethods[i]
            if im.imp < len(&cx.idefs):
                if cx.idefs[im.imp].stru == st:
                    if found >= 0:
                        return -2
                    found = i
        i += 1
    return found


fn is_digit(c: int) -> bool:
    return c >= 48 and c <= 57

fn is_alpha(c: int) -> bool:
    return (c >= 97 and c <= 122) or (c >= 65 and c <= 90) or c == 95

fn is_alnum(c: int) -> bool:
    return is_alpha(c) or is_digit(c)

fn at(cx: &mut Cx, off: int) -> int:
    let i = cx.pos + off
    if i < 0:
        return -1
    if i >= len(&cx.src):
        return -1
    return char_at(&cx.src, i)

fn put(cx: &mut Cx, k: int, ival: int, sidx: int):
    let ln = cx.line
    push(&mut cx.toks, Tok(k, ln, ival, sidx))

fn kw_code(w: &str) -> int:
    if w == "let":
        return KW_LET
    if w == "mut":
        return KW_MUT
    if w == "fn":
        return KW_FN
    if w == "if":
        return KW_IF
    if w == "elif":
        return KW_ELIF
    if w == "else":
        return KW_ELSE
    if w == "while":
        return KW_WHILE
    if w == "for":
        return KW_FOR
    if w == "in":
        return KW_IN
    if w == "return":
        return KW_RETURN
    if w == "break":
        return KW_BREAK
    if w == "continue":
        return KW_CONTINUE
    if w == "pass":
        return KW_PASS
    if w == "true":
        return KW_TRUE
    if w == "false":
        return KW_FALSE
    if w == "and":
        return KW_AND
    if w == "or":
        return KW_OR
    if w == "not":
        return KW_NOT
    if w == "permit":
        return KW_PERMIT
    if w == "struct":
        return KW_STRUCT
    if w == "const":
        return KW_CONST
    if w == "list":
        return KW_LIST
    if w == "import":
        return KW_IMPORT
    if w == "enum":
        return KW_ENUM
    if w == "match":
        return KW_MATCH
    if w == "trait":
        return KW_TRAIT
    if w == "impl":
        return KW_IMPL
    if w == "where":
        return KW_WHERE
    if (w == "async" or w == "await" or w == "channel" or w == "extern"):
        return KW_UNSUPPORTED
    return 0

fn skip_comment(cx: &mut Cx):
    while at(cx, 0) != 10 and at(cx, 0) != -1:
        cx.pos += 1

fn lex_word(cx: &mut Cx):
    let start = cx.pos
    while is_alnum(at(cx, 0)):
        cx.pos += 1
    let w = substr(&cx.src, start, cx.pos)
    let mut kc = kw_code(&w)
    if cx.ext != 1 and (kc == KW_MATCH or kc == KW_ENUM):
        kc = 0
    let idx = add_str(cx, w)
    if kc == 0:
        put(cx, TK_IDENT, 0, idx)
    else:
        put(cx, TK_KW, kc, idx)

fn lex_num(cx: &mut Cx):
    let start = cx.pos
    let mut isf = false
    let mut go = true
    while go:
        let c = at(cx, 0)
        if is_digit(c):
            cx.pos += 1
        elif c == 46 and is_digit(at(cx, 1)):
            isf = true
            cx.pos += 2
            while is_digit(at(cx, 0)):
                cx.pos += 1
            go = false
        else:
            go = false
    if not isf and (at(cx, 0) == 101 or at(cx, 0) == 69):
        if is_digit(at(cx, 1)):
            isf = true
    if isf:
        let ec = at(cx, 0)
        if ec == 101 or ec == 69:
            let s2 = at(cx, 1)
            if is_digit(s2):
                cx.pos += 2
                while is_digit(at(cx, 0)):
                    cx.pos += 1
            elif (s2 == 43 or s2 == 45) and is_digit(at(cx, 2)):
                cx.pos += 3
                while is_digit(at(cx, 0)):
                    cx.pos += 1
    if isf:
        let txt = substr(&cx.src, start, cx.pos)
        let idx = add_str(cx, txt)
        put(cx, TK_FLOATLIT, 0, idx)
        return
    let mut v = 0
    let mut too_big = false
    let mut i = start
    while i < cx.pos:
        let d = char_at(&cx.src, i) - 48
        if v > 922337203685477580:
            too_big = true
        elif v == 922337203685477580 and d > 7:
            too_big = true
        else:
            v = v * 10 + d
        i += 1
    if too_big:
        err_here(cx, to_str("integer literal is too large for a 64-bit int"))
    put(cx, TK_INTLIT, v, -1)

fn lex_str(cx: &mut Cx):
    cx.pos += 1
    let mut t = to_str("")
    let mut done = false
    while not done:
        let c = at(cx, 0)
        if c == -1 or c == 10:
            err_here(cx, to_str("unterminated string literal"))
            done = true
        elif c == 34:
            cx.pos += 1
            done = true
        elif c == 92:
            cx.pos += 1
            let e = at(cx, 0)
            if e == 110:
                t += "\n"
            elif e == 116:
                t += "\t"
            elif e == 114:
                t += "\r"
            elif e == 92:
                t += "\\"
            elif e == 34:
                t += "\""
            elif e == 48:
                t += "\0"
            else:
                err_here(cx, to_str("unknown escape sequence in string literal"))
            cx.pos += 1
        else:
            let start = cx.pos
            let mut go = true
            while go:
                let d = at(cx, 0)
                if d == -1 or d == 10 or d == 34 or d == 92:
                    go = false
                else:
                    cx.pos += 1
            t += substr(&cx.src, start, cx.pos)
    let idx = add_str(cx, t)
    put(cx, TK_STRLIT, 0, idx)

fn two(cx: &mut Cx, code: int):
    cx.pos += 2
    put(cx, TK_OP, code, -1)

fn one(cx: &mut Cx, code: int):
    cx.pos += 1
    put(cx, TK_OP, code, -1)

fn lex_op(cx: &mut Cx):
    let c = at(cx, 0)
    let d = at(cx, 1)
    if c == 45 and d == 62:
        two(cx, OP_ARROW)
        return
    if c == 46 and d == 46:
        two(cx, OP_DOTDOT)
        return
    if c == 61 and d == 61:
        two(cx, OP_EQ)
        return
    if c == 33 and d == 61:
        two(cx, OP_NE)
        return
    if c == 60 and d == 61:
        two(cx, OP_LE)
        return
    if c == 62 and d == 61:
        two(cx, OP_GE)
        return
    if c == 43 and d == 61:
        two(cx, OP_PLUSEQ)
        return
    if c == 45 and d == 61:
        two(cx, OP_MINUSEQ)
        return
    if c == 42 and d == 61:
        two(cx, OP_STAREQ)
        return
    if c == 47 and d == 61:
        two(cx, OP_SLASHEQ)
        return
    if c == 37 and d == 61:
        two(cx, OP_PERCENTEQ)
        return
    if c == 40:
        one(cx, OP_LPAREN)
        return
    if c == 41:
        one(cx, OP_RPAREN)
        return
    if c == 91:
        one(cx, OP_LBRACK)
        return
    if c == 93:
        one(cx, OP_RBRACK)
        return
    if c == 44:
        one(cx, OP_COMMA)
        return
    if c == 58:
        one(cx, OP_COLON)
        return
    if c == 61:
        one(cx, OP_ASSIGN)
        return
    if c == 43:
        one(cx, OP_PLUS)
        return
    if c == 45:
        one(cx, OP_MINUS)
        return
    if c == 42:
        one(cx, OP_STAR)
        return
    if c == 47:
        one(cx, OP_SLASH)
        return
    if c == 37:
        one(cx, OP_PERCENT)
        return
    if c == 60:
        one(cx, OP_LT)
        return
    if c == 62:
        one(cx, OP_GT)
        return
    if c == 46:
        one(cx, OP_DOT)
        return
    if c == 38:
        one(cx, OP_AMP)
        return
    if c == 59:
        one(cx, OP_SEMI)
        return
    if c == 39:
        err_here(cx, to_str("lifetimes (`'a`) are not part of the stage 1 subset"))
        cx.pos += 1
        return
    err_here(cx, to_str("unexpected character with byte value ") + to_str(c))
    cx.pos += 1

fn emit_indent(cx: &mut Cx, sp: int):
    let top = cx.indents[len(&cx.indents) - 1]
    if sp > top:
        push(&mut cx.indents, sp)
        put(cx, TK_INDENT, 0, -1)
    elif sp < top:
        let mut go = true
        while go:
            if len(&cx.indents) <= 1:
                go = false
            elif sp >= cx.indents[len(&cx.indents) - 1]:
                go = false
            else:
                pop(&mut cx.indents)
                put(cx, TK_DEDENT, 0, -1)
        let now = cx.indents[len(&cx.indents) - 1]
        if now != sp:
            err_here(cx, to_str("inconsistent indentation: expected ")
                   + to_str(now) + to_str(" spaces, found ") + to_str(sp))

fn lex_run(cx: &mut Cx):
    if len(&cx.src) >= 3:
        if char_at(&cx.src, 0) == 239 and char_at(&cx.src, 1) == 187 and char_at(&cx.src, 2) == 191:
            cx.pos = 3
    push(&mut cx.indents, 0)
    let mut line_start = true
    let mut go = true
    while go:
        if cx.pos >= len(&cx.src):
            go = false
        elif line_start and cx.depth == 0:
            let mut sp = 0
            while at(cx, 0) == 32:
                cx.pos += 1
                sp += 1
            let c = at(cx, 0)
            if c == 10:
                cx.pos += 1
                cx.line += 1
            elif c == 13:
                cx.pos += 1
            elif c == 35:
                skip_comment(cx)
            elif c == -1:
                go = false
            else:
                emit_indent(cx, sp)
                line_start = false
        else:
            let c = at(cx, 0)
            if c == -1:
                go = false
            elif c == 10:
                cx.pos += 1
                if cx.depth > 0:
                    cx.line += 1
                else:
                    put(cx, TK_NL, 0, -1)
                    cx.line += 1
                    line_start = true
            elif c == 13:
                cx.pos += 1
            elif c == 32:
                cx.pos += 1
            elif c == 9:
                err_here(cx, to_str("tab in source; CodeFun indents with spaces"))
                cx.pos += 1
            elif c == 35:
                skip_comment(cx)
            elif is_alpha(c):
                lex_word(cx)
            elif is_digit(c):
                lex_num(cx)
            elif c == 34:
                lex_str(cx)
            else:
                let before = len(&cx.toks)
                lex_op(cx)
                if len(&cx.toks) > before:
                    let t = cx.toks[len(&cx.toks) - 1]
                    if t.ival == OP_LPAREN or t.ival == OP_LBRACK:
                        cx.depth += 1
                    elif t.ival == OP_RPAREN or t.ival == OP_RBRACK:
                        if cx.depth > 0:
                            cx.depth -= 1
    if len(&cx.toks) > 0:
        let last = cx.toks[len(&cx.toks) - 1]
        if last.k != TK_NL and last.k != TK_DEDENT:
            put(cx, TK_NL, 0, -1)
    while len(&cx.indents) > 1:
        pop(&mut cx.indents)
        put(cx, TK_DEDENT, 0, -1)
    put(cx, TK_EOF, 0, -1)
    cx.pos = 0
    cx.cur_line = 1
    cx.depth = 0


fn cur(cx: &Cx) -> Tok:
    if cx.pos >= len(&cx.toks):
        return Tok(TK_EOF, cx.cur_line, 0, -1)
    return cx.toks[cx.pos]

fn adv(cx: &mut Cx):
    if cx.pos < len(&cx.toks):
        let t = cx.toks[cx.pos]
        cx.cur_line = t.line
        cx.pos += 1

fn isk(cx: &Cx, k: int) -> bool:
    let t = cur(cx)
    return t.k == k

fn isop(cx: &Cx, code: int) -> bool:
    let t = cur(cx)
    return t.k == TK_OP and t.ival == code

fn iskw(cx: &Cx, code: int) -> bool:
    let t = cur(cx)
    return t.k == TK_KW and t.ival == code

fn desc(cx: &Cx, t: Tok) -> str:
    if t.k == TK_INTLIT:
        return to_str("an integer")
    if t.k == TK_FLOATLIT:
        return to_str("a number")
    if t.k == TK_STRLIT:
        return to_str("a string")
    if t.k == TK_IDENT:
        return to_str("`") + text(cx, t.sidx) + to_str("`")
    if t.k == TK_KW:
        return to_str("`") + text(cx, t.sidx) + to_str("`")
    if t.k == TK_OP:
        return to_str("`") + op_name(t.ival) + to_str("`")
    if t.k == TK_NL:
        return to_str("end of line")
    if t.k == TK_INDENT:
        return to_str("indent")
    if t.k == TK_DEDENT:
        return to_str("dedent")
    return to_str("end of file")

fn eat_op(cx: &mut Cx, code: int) -> bool:
    if isop(cx, code):
        adv(cx)
        return true
    return false

fn eat_kw(cx: &mut Cx, code: int) -> bool:
    if iskw(cx, code):
        adv(cx)
        return true
    return false

fn need_op(cx: &mut Cx, code: int, what: str) -> bool:
    if eat_op(cx, code):
        return true
    let t = cur(&cx)
    let d = desc(&cx, t)
    err_syntax(&mut cx, t.line, to_str("expected ") + what + to_str(", found ") + d)
    return false

fn skip_line(cx: &mut Cx):
    let mut go = true
    while go:
        if isk(cx, TK_EOF) or isk(cx, TK_NL):
            go = false
        else:
            adv(cx)
    if isk(cx, TK_NL):
        adv(cx)

fn end_stmt(cx: &mut Cx):
    if isk(cx, TK_NL):
        adv(cx)
    elif isk(cx, TK_EOF) or isk(cx, TK_DEDENT):
        pass
    else:
        let t = cur(&cx)
        let d = desc(&cx, t)
        err_syntax(&mut cx, t.line, to_str("expected end of line, found ") + d)
        skip_line(cx)

fn need_colon(cx: &mut Cx):
    if not need_op(cx, OP_COLON, to_str("`:`")):
        skip_line(cx)

fn parse_permit(cx: &mut Cx):
    let t = cur(cx)
    let line = t.line
    adv(cx)
    let mt = cur(cx)
    let mut kind = -1
    if mt.k == TK_IDENT:
        let w = text(cx, mt.sidx)
        if w == "fs_read":
            kind = 0
        elif w == "fs_write":
            kind = 1
        elif w == "ffi":
            kind = 2
    adv(cx)
    let st = cur(cx)
    let mut path = -1
    if st.k == TK_STRLIT:
        path = st.sidx
    adv(cx)
    let kw = text(cx, mt.sidx)
    let mut pw = to_str("")
    if path >= 0:
        pw = text(cx, path)
    if kind < 0:
        let kc = dg_last_col(&cx.src, mt.line, &kw)
        let mut mn = to_str("permission `") + clone(&kw) + to_str("` is not available")
        err_span(cx, mt.line, to_str("0601"), mn, kc, len(&kw),
                    to_str("unknown or unsupported permission"),
                    to_str("CodeFun has no network or process APIs, and threads need no permission; supported: fs_read, fs_write, ffi"))
    elif kind == 2:
        if ffi_spec_kind(&pw) == 0:
            let kc2 = dg_last_col(&cx.src, mt.line, &kw)
            let mut mn2 = to_str("`permit ffi \"") + clone(&pw) + to_str("\"` does not name a usable C library")
            err_span(cx, mt.line, to_str("0601"), mn2, kc2, len(&kw),
                        to_str("not a library name or a .c, .o or .a file in the program's folder"),
                        to_str("write a library name like `\"m\"` (linked as -lm) or a file like `\"helpers.c\"`; no absolute paths, `..` or leading `-`"))
    else:
        if all_slash(&pw):
            let sc = dg_find_col(&cx.src, st.line, "\"")
            let mut mn3 = to_str("permit prefix \"") + clone(&pw) + to_str("\" would grant access to the whole file system")
            let mut h3 = to_str("name the directory you need, for example `permit ") + clone(&kw) + to_str(" \"data/\"`")
            err_span(cx, st.line, to_str("0601"), mn3, sc, len(&pw) + 2,
                        to_str("an empty prefix (or one made only of `/`) matches every path"), h3)
    push(&mut cx.permits, kind)
    push(&mut cx.permpaths, path)
    push(&mut cx.permlines, line)
    skip_line(cx)

fn parse_program(cx: &mut Cx) -> int:
    let mut head = -1
    let mut tail = -1
    let mut go = true
    while go:
        if isk(cx, TK_EOF):
            go = false
        elif isk(cx, TK_NL):
            adv(cx)
        elif iskw(cx, KW_STRUCT):
            parse_struct(cx)
        elif iskw(cx, KW_CONST):
            parse_const(cx)
        elif iskw(cx, KW_TRAIT):
            parse_trait(cx)
        elif iskw(cx, KW_IMPL):
            parse_impl(cx)
        elif iskw(cx, KW_ENUM):
            if cx.ext == 1:
                parse_enum(cx)
            else:
                top_error(cx)
                skip_to_fn(cx)
        elif iskw(cx, KW_LET) and cx.ext == 1:
            parse_global(cx)
        elif iskw(cx, KW_PERMIT):
            parse_permit(cx)
        elif iskw(cx, KW_IMPORT):
            let modfns = load_module(cx)
            if modfns >= 0:
                if head < 0:
                    head = modfns
                else:
                    set_nx(cx, tail, modfns)
                tail = chain_end(cx, modfns)
        elif iskw(cx, KW_FN):
            let f = parse_fn(cx)
            if f >= 0:
                if head < 0:
                    head = f
                else:
                    set_nx(cx, tail, f)
                tail = f
        else:
            top_error(cx)
            skip_to_fn(cx)
    return head

fn chain_end(cx: &Cx, n: int) -> int:
    let mut i = n
    while i >= 0:
        if cx.nodes[i].nx < 0:
            return i
        i = cx.nodes[i].nx
    return -1

fn load_module(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let m = parse_name(cx, to_str("a module name"))
    end_stmt(cx)
    if is_module(cx, m):
        return -1
    let mtxt = text(&cx, m)
    if mtxt == cx.mainname:
        return -1
    let mut path = to_str("in/") + mtxt
    path += ".fun"
    let src = read_file(path)
    if len(src) == 0:
        err_syntax(cx, line, to_str("cannot read module file `") + path + to_str("`"))
        return -1
    push(&mut cx.imports, m)
    let pfx = add_str(cx, mtxt + to_str("."))
    let saved_toks = clone(&cx.toks)
    let saved_src = clone(&cx.src)
    let saved_pos = cx.pos
    let saved_line = cx.line
    let saved_depth = cx.depth
    let saved_ind = clone(&cx.indents)
    let saved_pfx = cx.modpfx
    cx.toks = list[Tok]()
    cx.indents = list[int]()
    cx.src = src
    cx.pos = 0
    cx.line = 1
    cx.depth = 0
    cx.modpfx = pfx
    lex_run(cx)
    let fns = parse_program(cx)
    cx.toks = saved_toks
    cx.src = saved_src
    cx.pos = saved_pos
    cx.line = saved_line
    cx.depth = saved_depth
    cx.indents = saved_ind
    cx.modpfx = saved_pfx
    return fns

fn top_error(cx: &mut Cx):
    let t = cur(&cx)
    if t.k == TK_KW and t.ival == KW_UNSUPPORTED:
        let w = text(&cx, t.sidx)
        err_syntax(&mut cx, t.line, to_str("`") + w + to_str("` is not supported by FunC yet"))
    elif t.k == TK_KW or t.k == TK_IDENT:
        let w2 = text(&cx, t.sidx)
        err_code(cx, t.line, to_str("0001"),
                    to_str("expected a declaration, found `") + w2 + to_str("`"))
    else:
        let d = desc(&cx, t)
        err_code(cx, t.line, to_str("0001"), to_str("expected a declaration, found ") + d)

fn skip_to_fn(cx: &mut Cx):
    let mut go = true
    while go:
        if isk(cx, TK_EOF) or iskw(cx, KW_FN):
            go = false
        else:
            adv(cx)

fn parse_name(cx: &mut Cx, what: str) -> int:
    if isk(cx, TK_IDENT):
        let t = cur(&cx)
        let idx = t.sidx
        adv(cx)
        return idx
    let t = cur(&cx)
    let d = desc(&cx, t)
    err_syntax(&mut cx, t.line, to_str("expected ") + what + to_str(", found ") + d)
    if not isk(cx, TK_NL) and not isk(cx, TK_EOF) and not isk(cx, TK_DEDENT):
        adv(cx)
    return -1

fn register_list(cx: &mut Cx, elem: int):
    let lt = mklst(elem)
    let mut i = 0
    while i < len(&cx.lists):
        if cx.lists[i] == lt:
            return
        i += 1
    push(&mut cx.lists, lt)

fn parse_type(cx: &mut Cx) -> int:
    if isop(cx, OP_AMP):
        adv(cx)
        let mut m = 0
        if iskw(cx, KW_MUT):
            adv(cx)
            m = 1
        let inner = parse_type(cx)
        return mkref(inner, m)
    if isop(cx, OP_LBRACK):
        adv(cx)
        let el2 = parse_type(cx)
        if not need_op(cx, OP_SEMI, to_str("`;` in `[T; N]`")):
            return TY_ERR
        let nt = cur(&cx)
        let mut cnt = -1
        if nt.k == TK_INTLIT:
            cnt = nt.ival
        elif nt.k == TK_IDENT:
            let cq = qualify(cx, nt.sidx)
            let ci = const_find(cx, cq)
            if ci >= 0:
                cnt = cx.consts[ci].val
        if cnt < 0:
            let d2 = desc(&cx, nt)
            err_syntax(&mut cx, nt.line, to_str("a fixed array needs a constant length, found ") + d2)
            return TY_ERR
        adv(cx)
        need_op(cx, OP_RBRACK, to_str("`]`"))
        if cnt <= 0:
            let mut zc = dg_find_col(&cx.src, nt.line, "[")
            if zc < 0:
                let lt16 = dg_line_text(&cx.src, nt.line)
                zc = dg_first_nb(&lt16)
            err_span(cx, nt.line, to_str("0101"), to_str("array length must be positive"), zc, 1,
                        to_str("length is 0"), to_str(""))
            return TY_ERR
        return mkarr(cx, el2, cnt)
    if iskw(cx, KW_LIST):
        adv(cx)
        if not need_op(cx, OP_LBRACK, to_str("`[` after `list`")):
            return TY_ERR
        let el = parse_type(cx)
        need_op(cx, OP_RBRACK, to_str("`]`"))
        register_list(cx, el)
        return mklst(el)
    if isk(cx, TK_IDENT):
        let t = cur(&cx)
        let idx = t.sidx
        let nm = text(&cx, idx)
        let ln = t.line
        adv(cx)
        if nm == "int":
            return TY_INT
        if nm == "bool":
            return TY_BOOL
        if nm == "float":
            return TY_FLOAT
        if nm == "str":
            return TY_STR
        if nm == "Self":
            if cx.self_ty == -1:
                err_code(cx, ln, to_str("0104"),
                            to_str("`Self` is only available inside a `trait` or an `impl`"))
                diag_label_set(cx, to_str("no type to stand for here"))
                diag_help_set(cx, to_str("write the concrete type, for example `&Point`"))
                return TY_ERR
            return cx.self_ty
        let tpp = tpname_find(cx, idx)
        if tpp >= 0:
            return mk_tp(tpp)
        if isop(cx, OP_LBRACK):
            let gsi = gstruct_find(cx, idx)
            let gsq = gstruct_find(cx, qualify(cx, idx))
            let mut gs2 = gsi
            if gs2 < 0:
                gs2 = gsq
            if gs2 >= 0:
                adv(cx)
                let targs = parse_targs(cx)
                let gsn = cx.gstructs[gs2].sidx
                return ginst_add(cx, gsn, targs, ln)
        let si = struct_find(cx, idx)
        if si >= 0:
            return TY_STRUCT_BASE + si
        if isop(cx, OP_DOT):
            adv(cx)
            let t2 = cur(&cx)
            if t2.k == TK_IDENT:
                adv(cx)
                let mt2 = text(&cx, idx)
                let ft2 = text(&cx, t2.sidx)
                let mut q = add_str(cx, mt2 + to_str(".") + ft2)
                if mt2 == cx.mainname:
                    q = t2.sidx
                let si2 = struct_find(cx, q)
                if si2 >= 0:
                    return TY_STRUCT_BASE + si2
                err_name(cx, ln, to_str("unknown struct `"), q, to_str("`"))
                return TY_ERR
        let q2 = qualify(cx, idx)
        let si3 = struct_find(cx, q2)
        if si3 >= 0:
            return TY_STRUCT_BASE + si3
        let gs3 = gstruct_find(cx, q2)
        if gs3 >= 0:
            let gd = cx.gstructs[gs3]
            let ntp = chain_len(cx, gd.tparams)
            let gnm = text(&cx, gd.sidx)
            let mut msg = to_str("struct `") + clone(&gnm) + to_str("` takes ") + to_str(ntp)
            if ntp == 1:
                msg += to_str(" type argument but none were supplied")
            else:
                msg += to_str(" type arguments but none were supplied")
            let mut h = to_str("write `") + clone(&gnm) + to_str("[...]` with the concrete types, for example `")
            h += gnm + to_str("[int]`")
            err_needle(cx, ln, to_str("0101"), msg, &gnm, to_str("missing type arguments"), h)
            return TY_ERR
        let nm2 = clone(&nm)
        let c0 = dg_last_col(&cx.src, ln, &nm2)
        let mut m1 = to_str("cannot find type `") + clone(&nm2) + to_str("` in this scope")
        let mut h1 = suggest_help(&cx, &nm2, 1)
        if len(&h1) == 0:
            h1 = to_str("built-in types are int, float, bool, str, [T; N], list[T], JoinHandle[T], Task[T], Channel[T]; declare structs with `struct Name:`")
        err_span(cx, ln, to_str("0102"), m1, c0, len(&nm2), to_str("unknown type"), h1)
        return TY_ERR
    let t = cur(&cx)
    let d = desc(&cx, t)
    err_syntax(&mut cx, t.line, to_str("expected a type, found ") + d)
    return TY_ERR

fn parse_struct(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let rawname = parse_name(cx, to_str("a struct name"))
    let name = qualify(cx, rawname)
    if isop(cx, OP_LBRACK):
        adv(cx)
        return parse_gstruct(cx, name, line)
    let sdup = struct_find(cx, name)
    if sdup >= 0:
        let snm = text(&cx, name)
        let fl = cx.structs[sdup].line
        let mut m = to_str("struct `") + clone(&snm) + to_str("` is defined more than once")
        dg_dup_def(&mut cx, line, fl, to_str("0102"), m, to_str("struct "), clone(&snm))
    let mut fields = -1
    let mut tail = -1
    if not need_op(cx, OP_COLON, to_str("`:` after a struct name")):
        skip_line(cx)
        push(&mut cx.structs, StructDef(name, -1, line))
        return -1
    if not isk(cx, TK_NL):
        let t2 = cur(&cx)
        let d = desc(&cx, t2)
        err_syntax(&mut cx, t2.line, to_str("expected end of line, found ") + d)
        skip_line(cx)
        push(&mut cx.structs, StructDef(name, -1, line))
        return -1
    adv(cx)
    if not isk(cx, TK_INDENT):
        let t2 = cur(&cx)
        let d = desc(&cx, t2)
        err_syntax(&mut cx, t2.line, to_str("expected an indented field list, found ") + d)
        push(&mut cx.structs, StructDef(name, -1, line))
        return -1
    adv(cx)
    let mut go = true
    while go:
        if isk(cx, TK_DEDENT):
            adv(cx)
            go = false
        elif isk(cx, TK_EOF):
            go = false
        elif isk(cx, TK_NL):
            adv(cx)
        else:
            let ft = cur(&cx)
            let fname = parse_name(cx, to_str("a field name"))
            let mut fty = TY_ERR
            if need_op(cx, OP_COLON, to_str("`:` after a field name")):
                fty = parse_type(cx)
            end_stmt(cx)
            let f = mk(cx, NK_FIELDDECL, fname, fty, -1, -1, -1, ft.line)
            if fields < 0:
                fields = f
            else:
                set_nx(cx, tail, f)
            tail = f
    push(&mut cx.structs, StructDef(name, fields, line))
    return -1

fn const_eval(cx: &mut Cx, n: int) -> int:
    if n < 0:
        return 0
    let nd = cx.nodes[n]
    if nd.k == NK_INTLIT:
        return nd.a
    if nd.k == NK_BOOL:
        return nd.a
    if nd.k == NK_NAME:
        let ci = const_find(cx, nd.sidx)
        if ci >= 0:
            return cx.consts[ci].val
        err_name(cx, nd.line, to_str("unknown constant `"), nd.sidx, to_str("`"))
        return 0
    if nd.k == NK_UN:
        let v = const_eval(cx, nd.b)
        if nd.a == OP_NEG:
            return 0 - v
        return 0 - v
    if nd.k == NK_BIN:
        let l = const_eval(cx, nd.b)
        let r = const_eval(cx, nd.c)
        if nd.a == OP_PLUS:
            return l + r
        if nd.a == OP_MINUS:
            return l - r
        if nd.a == OP_STAR:
            return l * r
        if nd.a == OP_SLASH:
            if r == 0:
                return 0
            return l / r
        if nd.a == OP_PERCENT:
            if r == 0:
                return 0
            return l % r
    err(cx, nd.line, to_str("a `const` needs a constant expression of int literals and other constants"))
    return 0

fn parse_const(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let rawc = parse_name(cx, to_str("a constant name"))
    let name = qualify(cx, rawc)
    if eat_op(cx, OP_COLON):
        parse_type(cx)
    if not need_op(cx, OP_ASSIGN, to_str("`=` in a const declaration")):
        skip_line(cx)
        return -1
    let e = parse_expr(cx)
    let v = const_eval(cx, e)
    end_stmt(cx)
    if const_find(cx, name) >= 0:
        err_name(cx, line, to_str("constant `"), name, to_str("` is declared twice"))
    elif struct_find(cx, name) >= 0:
        err_name(cx, line, to_str("`"), name, to_str("` is already a struct"))
    else:
        push(&mut cx.consts, ConstDef(name, v))
    return -1

fn parse_fn(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let rawname = parse_name(cx, to_str("a function name"))
    let name = qualify(cx, rawname)
    let saved_tp = clone(&cx.tpnames)
    cx.tpnames = list[int]()
    let mut tparams = -1
    if isop(cx, OP_LBRACK):
        adv(cx)
        tparams = parse_tparams(cx)
    if not need_op(cx, OP_LPAREN, to_str("`(`")):
        skip_line(cx)
        cx.tpnames = saved_tp
        return -1
    let params = parse_params(cx)
    let mut ret = TY_VOID
    if eat_op(cx, OP_ARROW):
        ret = parse_type(cx)
    if iskw(cx, KW_WHERE):
        parse_where(cx, tparams)
    if not need_op(cx, OP_COLON, to_str("`:`")):
        skip_line(cx)
        cx.tpnames = saved_tp
        return -1
    let body = parse_block(cx)
    cx.tpnames = saved_tp
    let mp2 = cx.modpfx
    return mk_ex(cx, NK_FN, name, ret, params, body, mp2, line, tparams)

fn parse_params(cx: &mut Cx) -> int:
    let mut head = -1
    let mut tail = -1
    if isop(cx, OP_RPAREN):
        adv(cx)
        return -1
    let mut go = true
    while go:
        let t = cur(&cx)
        let line = t.line
        let mut m = 0
        if iskw(cx, KW_MUT):
            adv(cx)
            m = 1
        let nm = parse_name(cx, to_str("a parameter name"))
        let mut ty = TY_ERR
        if need_op(cx, OP_COLON, to_str("`:` after a parameter name")):
            ty = parse_type(cx)
        let p = mk(cx, NK_PARAM, nm, ty, -1, -1, m, line)
        if head < 0:
            head = p
        else:
            set_nx(cx, tail, p)
        tail = p
        if isop(cx, OP_RPAREN):
            adv(cx)
            go = false
        elif isop(cx, OP_COMMA):
            adv(cx)
            if isop(cx, OP_RPAREN):
                adv(cx)
                go = false
        else:
            let t2 = cur(&cx)
            let d = desc(&cx, t2)
            err_syntax(&mut cx, t2.line,
                   to_str("expected `,` or `)` in the parameter list, found ") + d)
            skip_line(cx)
            go = false
    return head

fn parse_block(cx: &mut Cx) -> int:
    if not isk(cx, TK_NL):
        let t = cur(&cx)
        let d = desc(&cx, t)
        err_syntax(&mut cx, t.line,
               to_str("expected end of line, found ") + d)
        return -1
    adv(cx)
    if not isk(cx, TK_INDENT):
        let t = cur(&cx)
        let mut d = to_str("")
        if t.k == TK_IDENT or t.k == TK_KW:
            d = text(&cx, t.sidx)
        let mut tl = len(&d)
        let mut c7 = -1
        if tl > 0:
            c7 = dg_last_col(&cx.src, t.line, &d)
        if c7 < 0:
            let lt7 = dg_line_text(&cx.src, t.line)
            c7 = dg_first_nb(&lt7)
            tl = 1
        err_span(cx, t.line, to_str("0001"), to_str("expected an indented block"), c7, tl,
                    to_str("expected an indented block"),
                    to_str("indent the block body by 4 spaces (use `pass` for an empty block)"))
        return -1
    adv(cx)
    let mut head = -1
    let mut tail = -1
    let mut go = true
    while go:
        if isk(cx, TK_DEDENT):
            adv(cx)
            go = false
        elif isk(cx, TK_EOF):
            go = false
        elif isk(cx, TK_NL):
            adv(cx)
        else:
            let s = parse_stmt(cx)
            if s >= 0:
                if head < 0:
                    head = s
                else:
                    set_nx(cx, tail, s)
                tail = s
    return head

fn parse_stmt(cx: &mut Cx) -> int:
    let t = cur(&cx)
    if t.k == TK_KW:
        if t.ival == KW_LET:
            return parse_let(cx)
        if t.ival == KW_IF:
            return parse_if(cx)
        if t.ival == KW_WHILE:
            return parse_while(cx)
        if t.ival == KW_FOR:
            return parse_for(cx)
        if t.ival == KW_MATCH and cx.ext == 1:
            return parse_match(cx)
        if t.ival == KW_RETURN:
            return parse_return(cx)
        if t.ival == KW_BREAK:
            adv(cx)
            end_stmt(cx)
            return mk(cx, NK_BREAK, -1, 0, -1, -1, -1, t.line)
        if t.ival == KW_CONTINUE:
            adv(cx)
            end_stmt(cx)
            return mk(cx, NK_CONTINUE, -1, 0, -1, -1, -1, t.line)
        if t.ival == KW_PASS:
            adv(cx)
            end_stmt(cx)
            return mk(cx, NK_PASS, -1, 0, -1, -1, -1, t.line)
        if t.ival == KW_UNSUPPORTED:
            let w = text(&cx, t.sidx)
            err_syntax(&mut cx, t.line, to_str("`") + w
                   + to_str("` is not supported by FunC yet"))
            skip_line(cx)
            return -1
    if t.k == TK_IDENT:
        return parse_expr_stmt(cx)
    if t.k == TK_INTLIT or t.k == TK_FLOATLIT or t.k == TK_STRLIT:
        return parse_expr_stmt(cx)
    if t.k == TK_KW and (t.ival == KW_TRUE or t.ival == KW_FALSE or t.ival == KW_NOT):
        return parse_expr_stmt(cx)
    if t.k == TK_OP and (t.ival == OP_STAR or t.ival == OP_MINUS
                            or t.ival == OP_LPAREN or t.ival == OP_AMP
                            or t.ival == OP_LBRACK):
        return parse_expr_stmt(cx)
    err_syntax(&mut cx, t.line, to_str("unexpected indentation"))
    skip_line(cx)
    return -1

fn parse_let(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let mut m = 0
    if iskw(cx, KW_MUT):
        adv(cx)
        m = 1
    let name = parse_name(cx, to_str("a variable name"))
    let mut ty = 0
    if eat_op(cx, OP_COLON):
        ty = parse_type(cx)
    let mut init = -1
    let mut deferred = -1
    if eat_op(cx, OP_ASSIGN):
        init = parse_expr(cx)
    else:
        if ty == 0 or ty == TY_ERR:
            let nm = text(&cx, name)
            let nl3 = len(&nm)
            let mut msg = to_str("`let ") + nm
            msg += to_str("` needs a type or an initial value")
            let nm4 = text(&cx, name)
            let c0 = dg_last_col(&cx.src, line, &nm4)
            let lb = clone(&msg)
            err_span(cx, line, to_str("0001"), msg, c0, nl3, lb,
                        to_str("write `let x = value` or `let x: type`"))
        else:
            deferred = 1
    end_stmt(cx)
    return mk(cx, NK_LET, name, ty, init, m, deferred, line)

fn parse_assign(cx: &mut Cx, target: int, line: int) -> int:
    let ot = cur(&cx)
    let op = ot.ival
    adv(cx)
    let val = parse_expr(cx)
    end_stmt(cx)
    return mk(cx, NK_ASSIGN, -1, op, target, val, -1, line)

fn parse_if(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let cond = parse_expr(cx)
    need_colon(cx)
    let body = parse_block(cx)
    let n = mk(cx, NK_IF, -1, cond, body, -1, -1, line)
    if iskw(cx, KW_ELIF) or iskw(cx, KW_ELSE):
        let alt = parse_if_tail(cx)
        set_c(cx, n, alt)
    return n

fn parse_if_tail(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    if iskw(cx, KW_ELIF):
        adv(cx)
        let cond = parse_expr(cx)
        need_colon(cx)
        let body = parse_block(cx)
        let n = mk(cx, NK_IF, -1, cond, body, -1, -1, line)
        if iskw(cx, KW_ELIF) or iskw(cx, KW_ELSE):
            let alt = parse_if_tail(cx)
            set_c(cx, n, alt)
        return n
    adv(cx)
    need_colon(cx)
    let body = parse_block(cx)
    return mk(cx, NK_ELSE, -1, -1, body, -1, -1, line)

fn parse_while(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let cond = parse_expr(cx)
    need_colon(cx)
    let body = parse_block(cx)
    return mk(cx, NK_WHILE, -1, cond, body, -1, -1, line)

fn parse_for(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let name = parse_name(cx, to_str("a loop variable"))
    if not eat_kw(cx, KW_IN):
        let t2 = cur(&cx)
        let d = desc(&cx, t2)
        err_syntax(&mut cx, t2.line, to_str("expected `in` in a `for` loop, found ") + d)
    let from = parse_expr(cx)
    let mut to = -1
    if eat_op(cx, OP_DOTDOT):
        to = parse_expr(cx)
    need_colon(cx)
    let body = parse_block(cx)
    return mk(cx, NK_FOR, name, from, to, body, -1, line)

fn parse_return(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let mut e = -1
    if not isk(cx, TK_NL) and not isk(cx, TK_EOF) and not isk(cx, TK_DEDENT):
        e = parse_expr(cx)
    end_stmt(cx)
    return mk(cx, NK_RET, -1, e, -1, -1, -1, line)

fn parse_expr_stmt(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    let e = parse_expr(cx)
    if e < 0:
        skip_line(cx)
        return -1
    let ot = cur(&cx)
    if ot.k == TK_OP and is_assign_op(ot.ival):
        return parse_assign(cx, e, line)
    end_stmt(cx)
    let nd = cx.nodes[e]
    if nd.k != NK_CALL and nd.k != NK_MCALL:
        let tx = dg_line_text(&cx.src, line)
        let c0 = dg_first_nb(&tx)
        let mut ln9 = len(&tx) - c0 + 1
        if ln9 < 1:
            ln9 = 1
        let cd9 = to_str("0101")
        let mm9 = to_str("expression statement has no effect")
        if dg_dup(cx, line, &cd9, &mm9) == 0:
            err_span(cx, line, cd9, mm9, c0, ln9,
                        to_str("only function calls can be used as statements"), to_str(""))
    return e

fn parse_expr(cx: &mut Cx) -> int:
    return parse_or(cx)

fn parse_or(cx: &mut Cx) -> int:
    let mut left = parse_and(cx)
    let mut go = true
    while go:
        if iskw(cx, KW_OR):
            let t = cur(&cx)
            adv(cx)
            let right = parse_and(cx)
            left = mk(cx, NK_BIN, -1, OP_OR, left, right, -1, t.line)
        else:
            go = false
    return left

fn parse_and(cx: &mut Cx) -> int:
    let mut left = parse_not(cx)
    let mut go = true
    while go:
        if iskw(cx, KW_AND):
            let t = cur(&cx)
            adv(cx)
            let right = parse_not(cx)
            left = mk(cx, NK_BIN, -1, OP_AND, left, right, -1, t.line)
        else:
            go = false
    return left

fn parse_not(cx: &mut Cx) -> int:
    let t = cur(&cx)
    if t.k == TK_KW and t.ival == KW_NOT:
        adv(cx)
        let e = parse_not(cx)
        return mk(cx, NK_UN, -1, OP_NOT, e, -1, -1, t.line)
    return parse_cmp(cx)

fn parse_cmp(cx: &mut Cx) -> int:
    let left = parse_add(cx)
    let t = cur(&cx)
    if t.k == TK_OP and is_cmp(t.ival):
        let op = t.ival
        adv(cx)
        let right = parse_add(cx)
        return mk(cx, NK_BIN, -1, op, left, right, -1, t.line)
    return left

fn parse_add(cx: &mut Cx) -> int:
    let mut left = parse_mul(cx)
    let mut go = true
    while go:
        let t = cur(&cx)
        if t.k == TK_OP and (t.ival == OP_PLUS or t.ival == OP_MINUS):
            let op = t.ival
            adv(cx)
            let right = parse_mul(cx)
            left = mk(cx, NK_BIN, -1, op, left, right, -1, t.line)
        else:
            go = false
    return left

fn parse_mul(cx: &mut Cx) -> int:
    let mut left = parse_unary(cx)
    let mut go = true
    while go:
        let t = cur(&cx)
        if t.k == TK_OP and (t.ival == OP_STAR or t.ival == OP_SLASH
                                or t.ival == OP_PERCENT):
            let op = t.ival
            adv(cx)
            let right = parse_unary(cx)
            left = mk(cx, NK_BIN, -1, op, left, right, -1, t.line)
        else:
            go = false
    return left

fn parse_unary(cx: &mut Cx) -> int:
    let t = cur(&cx)
    if t.k == TK_OP and t.ival == OP_STAR:
        adv(cx)
        let e0 = parse_unary(cx)
        return mk(cx, NK_DEREF, -1, e0, -1, -1, -1, t.line)
    if t.k == TK_OP and t.ival == OP_MINUS:
        adv(cx)
        let e = parse_unary(cx)
        return mk(cx, NK_UN, -1, OP_NEG, e, -1, -1, t.line)
    if t.k == TK_OP and t.ival == OP_AMP:
        adv(cx)
        let mut m = 0
        if iskw(cx, KW_MUT):
            adv(cx)
            m = 1
        let e = parse_unary(cx)
        return mk(cx, NK_ADDR, -1, e, m, -1, -1, t.line)
    return parse_postfix(cx)

fn next_lparen(cx: &Cx) -> int:
    let p1 = cx.pos + 1
    if p1 < len(&cx.toks):
        let t1 = cx.toks[p1]
        if t1.k == TK_OP and t1.ival == OP_LPAREN:
            return 1
    return 0

fn parse_postfix(cx: &mut Cx) -> int:
    let mut e = parse_primary(cx)
    let mut adj = cx.nodes[e]
    let mut go = true
    while go:
        adj = cx.nodes[e]
        let mut gen_name = 0
        if adj.k == NK_NAME:
            if gstruct_find(cx, adj.sidx) >= 0:
                gen_name = adj.sidx
            else:
                let gqq = qualify(cx, adj.sidx)
                if gstruct_find(cx, gqq) >= 0:
                    gen_name = gqq
        if isop(cx, OP_DOT):
            adj = cx.nodes[e]
            if adj.k == NK_NAME and is_module(cx, adj.sidx):
                adv(cx)
                let mline = adj.line
                let mtxt = text(&cx, adj.sidx)
                let f2 = parse_name(cx, to_str("a name after the module"))
                let f2txt = text(&cx, f2)
                let mut q3 = add_str(cx, mtxt + to_str(".") + f2txt)
                if mtxt == cx.mainname:
                    q3 = f2
                if isop(cx, OP_LPAREN):
                    adv(cx)
                    let args3 = parse_args(cx)
                    if struct_find(cx, q3) >= 0:
                        e = mk(cx, NK_STRUCTLIT, q3, args3, -1, -1, -1, mline)
                    else:
                        e = mk(cx, NK_CALL, q3, args3, -1, -1, -1, mline)
                else:
                    e = mk(cx, NK_NAME, q3, 0, -1, -1, -1, mline)
                continue
            let mut eq = -1
            if adj.k == NK_NAME and enum_find(cx, adj.sidx) >= 0:
                eq = adj.sidx
            if eq < 0 and adj.k == NK_NAME:
                let qn2 = qualify(cx, adj.sidx)
                if enum_find(cx, qn2) >= 0:
                    eq = qn2
            if eq >= 0:
                let eline = adj.line
                adv(cx)
                let vname = parse_name(cx, to_str("a variant name"))
                let mut vargs = -1
                if isop(cx, OP_LPAREN):
                    adv(cx)
                    vargs = parse_args(cx)
                e = enum_make(cx, eq, vname, vargs, eline)
                continue
            adv(cx)
            let f = parse_name(cx, to_str("a field name"))
            let base = cx.nodes[e]
            let ln = base.line
            e = mk(cx, NK_FIELD, f, e, -1, -1, -1, ln)
        elif isop(cx, OP_LBRACK) and gen_name == 0 and adj.k == NK_NAME and next_lparen(cx) == 0:
            let save_pos = cx.pos
            let save_line = cx.line
            let save_err = clone(&cx.err)
            let save_nerr = cx.nerr
            let save_nd = dg_mark(&cx)
            adv(cx)
            let targs1 = parse_targs(cx)
            let ln1 = adj.line
            let nm1 = adj.sidx
            if isop(cx, OP_LPAREN):
                adv(cx)
                let args1 = parse_args(cx)
                e = mk(cx, NK_CALL, nm1, args1, targs1, -1, -1, ln1)
            else:
                cx.pos = save_pos
                cx.line = save_line
                cx.err = save_err
                dg_rollback(cx, save_nd)
                cx.nerr = save_nerr
                adv(cx)
                let ix1 = parse_expr(cx)
                need_op(cx, OP_RBRACK, to_str("`]`"))
                e = mk(cx, NK_INDEX, -1, e, ix1, -1, -1, ln1)
        elif isop(cx, OP_LBRACK) and gen_name != 0:
            adv(cx)
            let targs0 = parse_targs(cx)
            let ln0 = adj.line
            need_op(cx, OP_LPAREN, to_str("`(` after the type arguments"))
            let args0 = parse_args(cx)
            e = mk(cx, NK_GENLIT, gen_name, args0, targs0, -1, -1, ln0)
        elif isop(cx, OP_LBRACK):
            adv(cx)
            let ix = parse_expr(cx)
            need_op(cx, OP_RBRACK, to_str("`]`"))
            let base = cx.nodes[e]
            let ln = base.line
            e = mk(cx, NK_INDEX, -1, e, ix, -1, -1, ln)
        elif isop(cx, OP_LPAREN):
            let base = cx.nodes[e]
            if base.k == NK_FIELD:
                let mln = base.line
                adv(cx)
                let margs = parse_args(cx)
                e = mk(cx, NK_MCALL, base.sidx, base.a, margs, -1, -1, mln)
            elif base.k == NK_NAME:
                let nm = base.sidx
                let ln = base.line
                adv(cx)
                let args = parse_args(cx)
                let qn = qualify(cx, nm)
                if struct_find(cx, nm) >= 0:
                    e = mk(cx, NK_STRUCTLIT, nm, args, -1, -1, -1, ln)
                elif struct_find(cx, qn) >= 0:
                    e = mk(cx, NK_STRUCTLIT, qn, args, -1, -1, -1, ln)
                elif gen_name != 0:
                    e = mk(cx, NK_GENLIT, gen_name, args, -1, -1, -1, ln)
                else:
                    e = mk(cx, NK_CALL, nm, args, -1, -1, -1, ln)
            else:
                err_syntax(&mut cx, base.line, to_str("only a name can be called"))
                adv(cx)
                let junk = parse_args(cx)
                e = mk(cx, NK_INTLIT, -1, 0, -1, -1, -1, base.line)
        else:
            go = false
    return e

fn parse_primary(cx: &mut Cx) -> int:
    let t = cur(&cx)
    if t.k == TK_INTLIT:
        adv(cx)
        return mk(cx, NK_INTLIT, -1, t.ival, -1, -1, -1, t.line)
    if t.k == TK_FLOATLIT:
        adv(cx)
        return mk(cx, NK_FLOATLIT, t.sidx, 0, -1, -1, -1, t.line)
    if t.k == TK_STRLIT:
        adv(cx)
        return mk(cx, NK_STRLIT, t.sidx, 0, -1, -1, -1, t.line)
    if t.k == TK_KW and (t.ival == KW_TRUE or t.ival == KW_FALSE):
        let mut b = 0
        if t.ival == KW_TRUE:
            b = 1
        adv(cx)
        return mk(cx, NK_BOOL, -1, b, -1, -1, -1, t.line)
    if t.k == TK_KW and t.ival == KW_LIST:
        adv(cx)
        if not need_op(cx, OP_LBRACK, to_str("`[` after `list`")):
            return mk(cx, NK_LISTLIT, -1, TY_ERR, -1, -1, -1, t.line)
        let el = parse_type(cx)
        need_op(cx, OP_RBRACK, to_str("`]`"))
        need_op(cx, OP_LPAREN, to_str("`(` to start an empty list"))
        need_op(cx, OP_RPAREN, to_str("`)`"))
        register_list(cx, el)
        return mk(cx, NK_LISTLIT, -1, el, -1, -1, -1, t.line)
    if t.k == TK_OP and t.ival == OP_LBRACK:
        adv(cx)
        let mut head = -1
        let mut last = -1
        let mut cnt2 = 0
        if isop(cx, OP_RBRACK):
            err_syntax(&mut cx, t.line, to_str("an array literal needs at least one value"))
        else:
            head = parse_expr(cx)
            last = head
            cnt2 = 1
            if isop(cx, OP_SEMI):
                adv(cx)
                let nt2 = cur(&cx)
                let mut rcnt = -1
                if nt2.k == TK_INTLIT:
                    rcnt = nt2.ival
                elif nt2.k == TK_IDENT:
                    let rq = qualify(cx, nt2.sidx)
                    let ri = const_find(cx, rq)
                    if ri >= 0:
                        rcnt = cx.consts[ri].val
                if rcnt < 0:
                    let d3 = desc(&cx, nt2)
                    err_syntax(&mut cx, nt2.line, to_str("an array needs a constant repeat count, found ") + d3)
                else:
                    adv(cx)
                cnt2 = rcnt
            else:
                while isop(cx, OP_COMMA):
                    adv(cx)
                    let e2 = parse_expr(cx)
                    set_nx(cx, last, e2)
                    last = e2
                    cnt2 += 1
        need_op(cx, OP_RBRACK, to_str("`]`"))
        return mk(cx, NK_ARRLIT, -1, head, -1, -1, cnt2, t.line)
    if t.k == TK_IDENT:
        adv(cx)
        return mk(cx, NK_NAME, t.sidx, 0, -1, -1, -1, t.line)
    if t.k == TK_OP and t.ival == OP_LPAREN:
        adv(cx)
        let e = parse_expr(cx)
        need_op(cx, OP_RPAREN, to_str("`)`"))
        return e
    let d = desc(&cx, t)
    err_syntax(&mut cx, t.line, to_str("expected an expression, found ") + d)
    if t.k != TK_NL and t.k != TK_EOF and t.k != TK_DEDENT:
        adv(cx)
    return mk(cx, NK_INTLIT, -1, 0, -1, -1, -1, t.line)

fn parse_args(cx: &mut Cx) -> int:
    let mut head = -1
    let mut tail = -1
    if isop(cx, OP_RPAREN):
        adv(cx)
        return -1
    let mut go = true
    while go:
        let e = parse_expr(cx)
        if e >= 0:
            if head < 0:
                head = e
            else:
                set_nx(cx, tail, e)
            tail = e
        if isop(cx, OP_COMMA):
            adv(cx)
        elif isop(cx, OP_RPAREN):
            adv(cx)
            go = false
        else:
            let t2 = cur(&cx)
            let d = desc(&cx, t2)
            err_syntax(&mut cx, t2.line,
                   to_str("expected `,` or `)` in the argument list, found ") + d)
            skip_line(cx)
            go = false
    return head

fn enum_zero(cx: &mut Cx, t: int, line: int) -> int:
    if t == TY_FLOAT:
        return mk(cx, NK_FLOATLIT, add_str(cx, to_str("0.0")), 0, -1, -1, -1, line)
    if t == TY_BOOL:
        return mk(cx, NK_BOOL, -1, 0, -1, -1, -1, line)
    return mk(cx, NK_INTLIT, -1, 0, -1, -1, -1, line)

fn enum_make(cx: &mut Cx, en: int, vname: int, uargs: int, line: int) -> int:
    let mut vargs = uargs
    let vi = variant_find(cx, en, vname)
    if vi < 0:
        let vn = text(&cx, vname)
        err_name(cx, line, to_str("`"), vname, to_str("` is not a variant of this enum"))
        return mk(cx, NK_INTLIT, -1, 0, -1, -1, -1, line)
    let v = cx.variants[vi]
    let mut given = 0
    let mut a = vargs
    while a >= 0:
        given += 1
        let an = cx.nodes[a].nx
        a = an
    if given != v.arity:
        let vn2 = text(&cx, vname)
        let en2 = text(&cx, en)
        err(cx, line, to_str("`") + en2 + to_str(".") + vn2 + to_str("` takes ")
               + to_str(v.arity) + to_str(" value(s), but ") + to_str(given) + to_str(" were given"))
        return mk(cx, NK_INTLIT, -1, 0, -1, -1, -1, line)
    let ei = enum_find(cx, en)
    let ed = cx.enums[ei]
    let tag = mk(cx, NK_INTLIT, -1, vi - ed.first, -1, -1, -1, line)
    let mut head = tag
    let mut tail = tag
    let mut k = 0
    while k < ed.nvar:
        let vk = cx.variants[ed.first + k]
        let mut j = 0
        while j < vk.arity:
            let mut argn = -1
            if k == vi - ed.first and vargs >= 0:
                argn = vargs
                let vn3 = cx.nodes[vargs].nx
                vargs = vn3
            else:
                argn = enum_zero(cx, variant_ty(cx, ed.first + k, j), line)
            set_nx(cx, tail, argn)
            tail = argn
            j += 1
        k += 1
    set_nx(cx, tail, -1)
    return mk(cx, NK_STRUCTLIT, en, head, -1, -1, -1, line)

fn parse_enum(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let rawname = parse_name(cx, to_str("an enum name"))
    let name = qualify(cx, rawname)
    if struct_find(cx, name) >= 0:
        err_name(cx, line, to_str("`"), name, to_str("` is declared twice"))
    if not need_op(cx, OP_COLON, to_str("`:` after an enum name")):
        skip_line(cx)
        return -1
    if not isk(cx, TK_NL):
        let t2 = cur(&cx)
        let d = desc(&cx, t2)
        err_syntax(&mut cx, t2.line, to_str("expected end of line, found ") + d)
        skip_line(cx)
        return -1
    adv(cx)
    if not isk(cx, TK_INDENT):
        let t2 = cur(&cx)
        let d = desc(&cx, t2)
        err_syntax(&mut cx, t2.line, to_str("expected an indented variant list, found ") + d)
        return -1
    adv(cx)
    let first = len(&cx.variants)
    let mut go = true
    while go:
        if isk(cx, TK_DEDENT):
            adv(cx)
            go = false
        elif isk(cx, TK_EOF):
            go = false
        elif isk(cx, TK_NL):
            adv(cx)
        else:
            let vt = cur(&cx)
            let vname = parse_name(cx, to_str("a variant name"))
            if enum_has_variant(cx, first, vname):
                err_name(cx, vt.line, to_str("variant `"), vname,
                            to_str("` is declared twice in this enum"))
                skip_line(cx)
            let vidx = len(&cx.variants) - first
            let mut arity = 0
            let mut tys = list[int]()
            if isop(cx, OP_LPAREN):
                adv(cx)
                let mut more = true
                while more:
                    if isop(cx, OP_RPAREN):
                        more = false
                    else:
                        let pt = cur(&cx)
                        let pt2 = parse_type(cx)
                        if pt2 != TY_INT and pt2 != TY_FLOAT and pt2 != TY_BOOL:
                            err_syntax(&mut cx, pt.line,
                                   to_str("an enum payload must be int, float or bool (it is copied by value)"))
                        push(&mut tys, pt2)
                        arity += 1
                        if isop(cx, OP_COMMA):
                            adv(cx)
                        elif not isop(cx, OP_RPAREN):
                            need_op(cx, OP_RPAREN, to_str("`)` after the payload types"))
                            more = false
                need_op(cx, OP_RPAREN, to_str("`)` after the payload types"))
            end_stmt(cx)
            if arity > 4:
                err_syntax(&mut cx, vt.line, to_str("an enum variant may carry at most 4 values"))
            let mut t0 = TY_INT
            let mut t1 = TY_INT
            let mut t2 = TY_INT
            let mut t3 = TY_INT
            if arity > 0:
                t0 = tys[0]
            if arity > 1:
                t1 = tys[1]
            if arity > 2:
                t2 = tys[2]
            if arity > 3:
                t3 = tys[3]
            let mut f0 = -1
            let mut f1 = -1
            let mut f2 = -1
            let mut f3 = -1
            if arity > 0:
                f0 = add_str(cx, fld_name(vidx, 0))
            if arity > 1:
                f1 = add_str(cx, fld_name(vidx, 1))
            if arity > 2:
                f2 = add_str(cx, fld_name(vidx, 2))
            if arity > 3:
                f3 = add_str(cx, fld_name(vidx, 3))
            push(&mut cx.variants, Variant(name, vname, arity, t0, t1, t2, t3, f0, f1, f2, f3))
    let mut head = -1
    let mut tail = -1
    let tg = add_str(cx, to_str("tag"))
    head = mk(cx, NK_FIELDDECL, tg, TY_INT, -1, -1, -1, line)
    tail = head
    let mut k = first
    while k < len(&cx.variants):
        let v = cx.variants[k]
        let mut j = 0
        while j < v.arity:
            let fldn = variant_fld(&cx, k, j)
            let fldt = variant_ty(&cx, k, j)
            let fnode = mk(cx, NK_FIELDDECL, fldn, fldt, -1, -1, -1, line)
            if head < 0:
                head = fnode
            else:
                set_nx(cx, tail, fnode)
            tail = fnode
            j += 1
        k += 1
    if struct_find(cx, name) < 0:
        push(&mut cx.structs, StructDef(name, head, line))
    let si = struct_find(cx, name)
    let nvar = len(&cx.variants) - first
    push(&mut cx.enums, EnumDef(name, first, nvar, line))
    return si

fn enum_has_variant(cx: &Cx, first: int, vname: int) -> bool:
    let mut k = first
    while k < len(&cx.variants):
        if cx.variants[k].name == vname:
            return true
        k += 1
    return false

fn fld_name(vidx: int, j: int) -> str:
    return to_str("v") + to_str(vidx) + to_str("_") + to_str(j)

fn parse_global(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let mut m = 0
    if iskw(cx, KW_MUT):
        adv(cx)
        m = 1
    let rawname = parse_name(cx, to_str("a global name"))
    let name = qualify(cx, rawname)
    let mut ty = 0
    if eat_op(cx, OP_COLON):
        ty = parse_type(cx)
    if not need_op(cx, OP_ASSIGN, to_str("`=` in a global declaration")):
        skip_line(cx)
        return -1
    let e = parse_expr(cx)
    end_stmt(cx)
    if global_find(cx, name) >= 0:
        err_name(cx, line, to_str("global `"), name, to_str("` is declared twice"))
        return -1
    if struct_find(cx, name) >= 0:
        err_name(cx, line, to_str("`"), name, to_str("` is already a struct"))
        return -1
    push(&mut cx.globals, Global(name, ty, m, e, line))
    return -1

fn parse_match(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let e = parse_expr(cx)
    if not need_op(cx, OP_COLON, to_str("`:` after the value of `match`")):
        skip_line(cx)
        return -1
    if not isk(cx, TK_NL):
        let t2 = cur(&cx)
        let d = desc(&cx, t2)
        err_syntax(&mut cx, t2.line, to_str("expected end of line, found ") + d)
        skip_line(cx)
        return -1
    adv(cx)
    if not isk(cx, TK_INDENT):
        let t2 = cur(&cx)
        let d = desc(&cx, t2)
        err_syntax(&mut cx, t2.line, to_str("expected an indented case list, found ") + d)
        return -1
    adv(cx)
    let mut head = -1
    let mut tail = -1
    let mut go = true
    while go:
        if isk(cx, TK_DEDENT):
            adv(cx)
            go = false
        elif isk(cx, TK_EOF):
            go = false
        elif isk(cx, TK_NL):
            adv(cx)
        else:
            let ct = cur(&cx)
            let mut vname = parse_name(cx, to_str("a variant name"))
            if isop(cx, OP_DOT):
                adv(cx)
                vname = parse_name(cx, to_str("a variant name"))
            let mut binds = -1
            let mut btail = -1
            if isop(cx, OP_LPAREN):
                adv(cx)
                let mut more = true
                while more:
                    if isop(cx, OP_RPAREN):
                        more = false
                    else:
                        let bt = cur(&cx)
                        let bn = parse_name(cx, to_str("a binding name"))
                        let bnode = mk(cx, NK_NAME, bn, 0, -1, -1, -1, bt.line)
                        if binds < 0:
                            binds = bnode
                        else:
                            set_nx(cx, btail, bnode)
                        btail = bnode
                        if isop(cx, OP_COMMA):
                            adv(cx)
                        elif not isop(cx, OP_RPAREN):
                            need_op(cx, OP_RPAREN, to_str("`)` after the bindings"))
                            more = false
                need_op(cx, OP_RPAREN, to_str("`)` after the bindings"))
            if not need_op(cx, OP_COLON, to_str("`:` after a case name")):
                skip_line(cx)
            else:
                let body = parse_block(cx)
                let cnode = mk(cx, NK_CASE, vname, body, binds, -1, -1, ct.line)
                if head < 0:
                    head = cnode
                else:
                    set_nx(cx, tail, cnode)
                tail = cnode
    return mk(cx, NK_MATCH, -1, e, head, -1, -1, line)

fn parse_targs(cx: &mut Cx) -> int:
    let mut head = -1
    let mut tail = -1
    let mut more = true
    while more:
        if isop(cx, OP_RBRACK):
            more = false
        else:
            let t = cur(&cx)
            let ty = parse_type(cx)
            let n = mk(cx, NK_TARG, -1, ty, -1, -1, -1, t.line)
            if head < 0:
                head = n
            else:
                set_nx(cx, tail, n)
            tail = n
            if isop(cx, OP_COMMA):
                adv(cx)
            elif not isop(cx, OP_RBRACK):
                need_op(cx, OP_RBRACK, to_str("`]` after the type arguments"))
                more = false
    need_op(cx, OP_RBRACK, to_str("`]` after the type arguments"))
    return head

fn parse_tparams(cx: &mut Cx) -> int:
    let mut head = -1
    let mut tail = -1
    let mut more = true
    while more:
        if isop(cx, OP_RBRACK):
            more = false
        else:
            let t = cur(&cx)
            let tn = parse_name(cx, to_str("a type parameter name"))
            push(&mut cx.tpnames, tn)
            let mut bounds = -1
            let mut btail = -1
            if isop(cx, OP_COLON):
                adv(cx)
                let mut bg = true
                while bg:
                    let bt = cur(&cx)
                    let mut bn = parse_name(cx, to_str("a trait name"))
                    if isop(cx, OP_DOT):
                        adv(cx)
                        let bp = text(&cx, bn)
                        let bn2 = parse_name(cx, to_str("a trait name"))
                        let bn2t = text(&cx, bn2)
                        bn = add_str(cx, bp + to_str(".") + bn2t)
                    let bq = qualify(cx, bn)
                    let bnode = mk(cx, NK_NAME, bq, 0, -1, -1, -1, bt.line)
                    if bounds < 0:
                        bounds = bnode
                    else:
                        set_nx(cx, btail, bnode)
                    btail = bnode
                    if isop(cx, OP_PLUS):
                        adv(cx)
                    else:
                        bg = false
            let n = mk(cx, NK_TPARAM, tn, bounds, -1, -1, -1, t.line)
            if head < 0:
                head = n
            else:
                set_nx(cx, tail, n)
            tail = n
            if isop(cx, OP_COMMA):
                adv(cx)
            elif not isop(cx, OP_RBRACK):
                need_op(cx, OP_RBRACK, to_str("`]` after the type parameters"))
                more = false
    need_op(cx, OP_RBRACK, to_str("`]` after the type parameters"))
    return head

fn parse_gstruct(cx: &mut Cx, name: int, line: int) -> int:
    let saved_tp = clone(&cx.tpnames)
    cx.tpnames = list[int]()
    let tparams = parse_tparams(cx)
    if iskw(cx, KW_WHERE):
        parse_where(cx, tparams)
    if not need_op(cx, OP_COLON, to_str("`:` after a struct name")):
        skip_line(cx)
        cx.tpnames = saved_tp
        return -1
    if not isk(cx, TK_NL):
        let t2 = cur(&cx)
        let d = desc(&cx, t2)
        err_syntax(&mut cx, t2.line, to_str("expected end of line, found ") + d)
        skip_line(cx)
        cx.tpnames = saved_tp
        return -1
    adv(cx)
    if not isk(cx, TK_INDENT):
        let t2 = cur(&cx)
        let d = desc(&cx, t2)
        err_syntax(&mut cx, t2.line, to_str("expected an indented field list, found ") + d)
        cx.tpnames = saved_tp
        return -1
    adv(cx)
    let mut fields = -1
    let mut tail = -1
    let mut go = true
    while go:
        if isk(cx, TK_DEDENT):
            adv(cx)
            go = false
        elif isk(cx, TK_EOF):
            go = false
        elif isk(cx, TK_NL):
            adv(cx)
        else:
            let ft = cur(&cx)
            let fname = parse_name(cx, to_str("a field name"))
            let mut fty = TY_ERR
            if need_op(cx, OP_COLON, to_str("`:` after a field name")):
                fty = parse_type(cx)
            end_stmt(cx)
            let f = mk(cx, NK_FIELDDECL, fname, fty, -1, -1, -1, ft.line)
            if fields < 0:
                fields = f
            else:
                set_nx(cx, tail, f)
            tail = f
    cx.tpnames = saved_tp
    if gstruct_find(cx, name) >= 0 or struct_find(cx, name) >= 0:
        err_name(cx, line, to_str("`"), name, to_str("` is declared twice"))
        return -1
    push(&mut cx.gstructs, GStruct(name, tparams, fields, line))
    return -1

fn parse_where(cx: &mut Cx, tparams: int):
    adv(cx)
    let mut go = true
    while go:
        let t = cur(&cx)
        let tn = parse_name(cx, to_str("a type parameter name"))
        if need_op(cx, OP_COLON, to_str("`:` after a type parameter in `where`")):
            let mut bg = true
            while bg:
                let bt = cur(&cx)
                let bn = parse_name(cx, to_str("a trait name"))
                let bq = qualify(cx, bn)
                let bnode = mk(cx, NK_NAME, bq, 0, -1, -1, -1, bt.line)
                let mut tp = tparams
                while tp >= 0:
                    if cx.nodes[tp].sidx == tn:
                        let old = cx.nodes[tp].a
                        set_nx(cx, bnode, old)
                        cx.nodes[tp].a = bnode
                        bg = false
                    tp = cx.nodes[tp].nx
                if bg:
                    let tnm = text(&cx, tn)
                    let tc0 = dg_last_col(&cx.src, t.line, &tnm)
                    let mut mt = to_str("`") + clone(&tnm) + to_str("` is not a type parameter of this declaration")
                    let mut mt2 = clone(&mt)
                    err_span(cx, t.line, to_str("0001"), mt, tc0, len(&tnm), mt2,
                                to_str("the type parameters are the ones in the brackets after the name"))
                    bg = false
                if isop(cx, OP_PLUS):
                    adv(cx)
                else:
                    bg = false
        if isop(cx, OP_COMMA):
            adv(cx)
        else:
            go = false

fn parse_trait(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let rawname = parse_name(cx, to_str("a trait name"))
    let name = qualify(cx, rawname)
    if tdecl_find(cx, name) >= 0:
        err_name(cx, line, to_str("`"), name, to_str("` is declared twice"))
    if not need_op(cx, OP_COLON, to_str("`:` after a trait name")):
        skip_line(cx)
        return -1
    if not isk(cx, TK_NL):
        skip_line(cx)
        return -1
    adv(cx)
    if not isk(cx, TK_INDENT):
        let t2 = cur(&cx)
        let d = desc(&cx, t2)
        err_syntax(&mut cx, t2.line, to_str("expected an indented list of methods, found ") + d)
        return -1
    adv(cx)
    let saved_self = cx.self_ty
    cx.self_ty = TY_SELF
    let saved_tp = clone(&cx.tpnames)
    cx.tpnames = list[int]()
    let mut methods = -1
    let mut tail = -1
    let mut go = true
    while go:
        if isk(cx, TK_DEDENT):
            adv(cx)
            go = false
        elif isk(cx, TK_EOF):
            go = false
        elif isk(cx, TK_NL):
            adv(cx)
        elif iskw(cx, KW_FN):
            let ft = cur(&cx)
            adv(cx)
            let mname = parse_name(cx, to_str("a method name"))
            let mut params = -1
            let mut ret = TY_VOID
            if need_op(cx, OP_LPAREN, to_str("`(` after a method name")):
                params = parse_params(cx)
                if eat_op(cx, OP_ARROW):
                    ret = parse_type(cx)
            end_stmt(cx)
            if not recv_ok(cx, params):
                let mnm0 = text(&cx, mname)
                let trn0 = text(&cx, name)
                let mc0 = dg_last_col(&cx.src, ft.line, &mnm0)
                let mut mtr = to_str("method `") + clone(&mnm0) + to_str("` of `") + clone(&trn0) + to_str("` needs a receiver")
                let mut htr = to_str("start with `self: &Self`, so a call like `value.") + clone(&mnm0)
                htr += to_str("()` knows what to borrow")
                err_span(cx, ft.line, to_str("0104"), mtr, mc0, len(&mnm0),
                            to_str("no parameters"), htr)
            let m = mk(cx, NK_MDECL, mname, params, ret, -1, -1, ft.line)
            if methods < 0:
                methods = m
            else:
                set_nx(cx, tail, m)
            tail = m
        else:
            let t3 = cur(&cx)
            let d3 = desc(&cx, t3)
            err_syntax(&mut cx, t3.line, to_str("expected a method signature, found ") + d3)
            skip_line(cx)
    cx.self_ty = saved_self
    cx.tpnames = saved_tp
    push(&mut cx.tdecls, TDecl(name, methods, line))
    return -1

fn recv_ok(cx: &Cx, params: int) -> bool:
    if params < 0:
        return false
    let pt = cx.nodes[params].a
    if not is_ref(pt):
        return false
    if ref_inner(pt) != TY_SELF:
        return false
    return true

fn parse_impl(cx: &mut Cx) -> int:
    let t = cur(&cx)
    let line = t.line
    adv(cx)
    let mut traw = parse_name(cx, to_str("a trait name"))
    if isop(cx, OP_DOT):
        adv(cx)
        let p1 = text(&cx, traw)
        let n1 = parse_name(cx, to_str("a trait name"))
        let n1t = text(&cx, n1)
        traw = add_str(cx, p1 + to_str(".") + n1t)
    let trname = qualify(cx, traw)
    let mut stru = -1
    let mut st = TY_ERR
    if iskw(cx, KW_FOR):
        adv(cx)
        let mut sraw = parse_name(cx, to_str("a struct name"))
        if isop(cx, OP_DOT):
            adv(cx)
            let p2 = text(&cx, sraw)
            let n2 = parse_name(cx, to_str("a struct name"))
            let n2t = text(&cx, n2)
            sraw = add_str(cx, p2 + to_str(".") + n2t)
        let sq = qualify(cx, sraw)
        stru = sq
        let si = struct_find(cx, sq)
        if si >= 0:
            st = TY_STRUCT_BASE + si
        elif gstruct_find(cx, sq) >= 0:
            let gn = text(&cx, sq)
            let trn2 = text(&cx, trname)
            err_needle(cx, line, to_str("0104"),
                          to_str("`") + gn + to_str("` is generic, and a trait cannot be implemented for it yet"),
                          &trn2, to_str("generic struct"),
                          to_str("implement the trait for a concrete struct, or wrap the generic one in one"))
        else:
            let nn = text(&cx, sq)
            err_full(cx, line, to_str("0104"),
                        to_str("cannot find struct `") + nn + to_str("` to implement for"),
                        to_str("not found"), to_str(""))
    else:
        err_code(cx, line, to_str("0104"), to_str("expected `for` after the trait name"))
    if not need_op(cx, OP_COLON, to_str("`:` after the impl header")):
        skip_line(cx)
        return -1
    if not isk(cx, TK_NL):
        skip_line(cx)
        return -1
    adv(cx)
    if not isk(cx, TK_INDENT):
        let t2 = cur(&cx)
        let d = desc(&cx, t2)
        err_syntax(&mut cx, t2.line, to_str("expected an indented list of methods, found ") + d)
        return -1
    adv(cx)
    let imp = len(&cx.idefs)
    push(&mut cx.idefs, ImplDef(trname, stru, line))
    let saved_self = cx.self_ty
    cx.self_ty = st
    let mut go = true
    while go:
        if isk(cx, TK_DEDENT):
            adv(cx)
            go = false
        elif isk(cx, TK_EOF):
            go = false
        elif isk(cx, TK_NL):
            adv(cx)
        elif iskw(cx, KW_FN):
            let ft = cur(&cx)
            adv(cx)
            let mraw = parse_name(cx, to_str("a method name"))
            let mname = qualify(cx, mraw)
            let mut params = -1
            let mut ret = TY_VOID
            if need_op(cx, OP_LPAREN, to_str("`(` after a method name")):
                params = parse_params(cx)
                if eat_op(cx, OP_ARROW):
                    ret = parse_type(cx)
            let body = -1
            let mut body2 = -1
            if need_op(cx, OP_COLON, to_str("`:` before a method body")):
                body2 = parse_block(cx)
            let base = text(&cx, stru)
            let mnm = text(&cx, mname)
            let full = add_str(cx, base + to_str("__") + mnm)
            let mpfx = cx.modpfx
            let fnode = mk_ex(cx, NK_FN, full, ret, params, body2, mpfx, ft.line, -1)
            push(&mut cx.instfn, fnode)
            let mut dup = -1
            let mut di = 0
            while di < len(&cx.imethods):
                if cx.imethods[di].imp == imp and cx.imethods[di].sidx == mname:
                    dup = di
                di += 1
            if dup >= 0:
                let mnm3 = text(&cx, mname)
                let nl6 = len(&mnm3)
                let trn6 = text(&cx, trname)
                let stn6 = text(&cx, stru)
                let mut m6 = to_str("`impl ") + clone(&trn6) + to_str(" for ") + clone(&stn6)
                m6 += to_str("` defines `") + clone(&mnm3) + to_str("` twice")
                let mut c6 = dg_find_col(&cx.src, ft.line, "fn ")
                if c6 >= 0:
                    c6 += 3
                else:
                    c6 = dg_last_col(&cx.src, ft.line, &mnm3)
                err_span(cx, ft.line, to_str("0104"), m6, c6, nl6,
                            to_str("duplicate method"), to_str(""))
                let fl6 = cx.imethods[dup].line
                let mut fc6 = dg_find_col(&cx.src, fl6, "fn ")
                if fc6 >= 0:
                    fc6 += 3
                else:
                    fc6 = dg_name_col(&cx.src, fl6, &mnm3)
                let mut n6 = to_str("first defined here")
                diag_note(cx, fl6, fc6, nl6, n6)
            else:
                push(&mut cx.imethods, IMeth(imp, mname, fnode, ft.line))
        else:
            let t3 = cur(&cx)
            let d3 = desc(&cx, t3)
            err_syntax(&mut cx, t3.line, to_str("expected a method body, found ") + d3)
            skip_line(cx)
    cx.self_ty = saved_self
    return -1


fn mo_nparams(cx: &Cx, head: int) -> int:
    let mut n = 0
    let mut a = head
    while a >= 0:
        n += 1
        a = cx.nodes[a].nx
    return n

fn mo_tag(cx: &Cx, t: int) -> str:
    if t == TY_INT:
        return to_str("i")
    if t == TY_BOOL:
        return to_str("b")
    if t == TY_FLOAT:
        return to_str("f")
    if t == TY_STR:
        return to_str("s")
    if is_mref(t):
        return to_str("M") + mo_tag(cx, ref_inner(t))
    if is_ref(t):
        return to_str("R") + mo_tag(cx, ref_inner(t))
    if is_struct(t):
        let si = struct_index(t)
        if si < len(&cx.structs):
            return to_str("S") + cname(cx, cx.structs[si].sidx)
        return to_str("Sx")
    if is_list(t):
        return to_str("L") + mo_tag(cx, list_elem(t))
    if is_arr(t):
        let an = arr_len(cx, t)
        return to_str("A") + mo_tag(cx, arr_elem(cx, t)) + to_str("_") + to_str(an)
    if is_ginst(t):
        let i = gi_index(t)
        if i < len(&cx.ginsts):
            let g = cx.ginsts[i]
            let mut out = to_str("G") + cname(cx, g.gsidx)
            let mut a = g.args
            while a >= 0:
                out += mo_tag(cx, cx.nodes[a].a)
                a = cx.nodes[a].nx
            return out
        return to_str("Gx")
    return to_str("u")

fn mo_find_decl(cx: &Cx, sidx: int) -> int:
    let mut f = cx.prog
    while f >= 0:
        let nd = cx.nodes[f]
        if nd.k == NK_FN and nd.sidx == sidx:
            return f
        f = nd.nx
    return -1

fn mo_new_name(cx: &mut Cx, base: int, tag: &str) -> int:
    let b = text(cx, base)
    return add_str(cx, b + to_str("__") + tag)

fn mo_has_tp_args(cx: &Cx, head: int) -> bool:
    let mut a = head
    while a >= 0:
        if has_tp(cx.nodes[a].a):
            return true
        if is_ginst(cx.nodes[a].a):
            return true
        a = cx.nodes[a].nx
    return false

fn mo_sub(cx: &mut Cx, t: int, targs: int) -> int:
    if t == 0 or t == TY_ERR:
        return t
    if is_tp(t):
        let pos = tp_pos(t)
        let got = targ_at(cx, targs, pos)
        if got == TY_ERR:
            return TY_ERR
        return got
    if is_mref(t):
        return mkref(mo_sub(cx, ref_inner(t), targs), 1)
    if is_ref(t):
        return mkref(mo_sub(cx, ref_inner(t), targs), 0)
    if is_list(t):
        let el = mo_sub(cx, list_elem(t), targs)
        return reg_list(cx, el)
    if is_arr(t):
        let el = mo_sub(cx, arr_elem(cx, t), targs)
        let n = arr_len(cx, t)
        return mkarr(cx, el, n)
    if is_ginst(t):
        let i = gi_index(t)
        if i < len(&cx.ginsts):
            let g = cx.ginsts[i]
            let mut head = -1
            let mut tail = -1
            let mut a = g.args
            while a >= 0:
                let araw = cx.nodes[a].a
                let at = mo_sub(cx, araw, targs)
                let aline = cx.nodes[a].line
                let n = mk(cx, NK_TARG, -1, at, -1, -1, -1, aline)
                if head < 0:
                    head = n
                else:
                    set_nx(cx, tail, n)
                tail = n
                a = cx.nodes[a].nx
            return ginst_add(cx, g.gsidx, head, g.line)
        return TY_ERR
    return t

fn mo_mat(cx: &mut Cx, gi: int) -> int:
    if gi < 0 or gi >= len(&cx.ginsts):
        return TY_ERR
    let done = cx.gmat[gi]
    if done >= 0:
        return TY_STRUCT_BASE + done
    if done == -2:
        err_here(cx, to_str("[0101] a generic struct cannot contain itself"))
        cx.gmat[gi] = -1
        return TY_ERR
    let g = cx.ginsts[gi]
    let gsi = gstruct_find(cx, g.gsidx)
    if gsi < 0:
        return TY_ERR
    let gd = cx.gstructs[gsi]
    let want = mo_nparams(cx, gd.tparams)
    let got = targs_len(cx, g.args)
    if want != got:
        let nm = text(&cx, g.gsidx)
        err(cx, g.line, to_str("[0103] `") + nm + to_str("` takes ") + to_str(want)
               + to_str(" type argument(s), but ") + to_str(got) + to_str(" were given"))
        cx.gmat[gi] = -1
        return TY_ERR
    let mut tag = to_str("")
    let mut a = g.args
    while a >= 0:
        let at = cx.nodes[a].a
        tag += mo_tag(cx, at)
        a = cx.nodes[a].nx
    let sname = mo_new_name(cx, g.gsidx, &tag)
    let have = struct_find(cx, sname)
    if have >= 0:
        cx.gmat[gi] = have
        return TY_STRUCT_BASE + have
    cx.gmat[gi] = -2
    let mut fields = -1
    let mut tail = -1
    let mut f = gd.fields
    while f >= 0:
        let fd = cx.nodes[f]
        let fty = mo_sub(cx, fd.a, g.args)
        let nf = mk(cx, NK_FIELDDECL, fd.sidx, fty, -1, -1, -1, fd.line)
        if fields < 0:
            fields = nf
        else:
            set_nx(cx, tail, nf)
        tail = nf
        push(&mut cx.gqueue, nf)
        f = fd.nx
    push(&mut cx.structs, StructDef(sname, fields, gd.line))
    let si = len(&cx.structs) - 1
    cx.gmat[gi] = si
    return TY_STRUCT_BASE + si

fn mo_norm(cx: &mut Cx, t: int) -> int:
    if t == 0 or t == TY_ERR:
        return t
    if is_ginst(t):
        return mo_mat(cx, gi_index(t))
    if is_mref(t):
        return mkref(mo_norm(cx, ref_inner(t)), 1)
    if is_ref(t):
        return mkref(mo_norm(cx, ref_inner(t)), 0)
    if is_list(t):
        let el2 = mo_norm(cx, list_elem(t))
        return reg_list(cx, el2)
    return t

fn mo_flush(cx: &mut Cx):
    let mut round = 0
    while len(&cx.gqueue) > 0:
        if round > 500:
            cx.gqueue = list[int]()
            return
        round += 1
        let pending = clone(&cx.gqueue)
        cx.gqueue = list[int]()
        let mut i = 0
        while i < len(&pending):
            let f = pending[i]
            let t = cx.nodes[f].a
            cx.nodes[f].a = mo_norm(cx, t)
            i += 1

fn mo_is_leaf(k: int) -> bool:
    if k == NK_INTLIT:
        return true
    if k == NK_FLOATLIT or k == NK_STRLIT or k == NK_BOOL:
        return true
    if k == NK_NAME or k == NK_BREAK or k == NK_CONTINUE or k == NK_PASS:
        return true
    return false

fn mo_cp(cx: &mut Cx, n: int, targs: int) -> int:
    if n < 0:
        return -1
    let nd = cx.nodes[n]
    let k = nd.k
    if mo_is_leaf(k):
        return mk(cx, k, nd.sidx, nd.a, nd.b, nd.c, nd.d, nd.line)
    if k == NK_LET:
        let mut ty = nd.a
        if ty != 0:
            ty = mo_norm(cx, mo_sub(cx, ty, targs))
        let ini = mo_cp(cx, nd.b, targs)
        return mk(cx, NK_LET, nd.sidx, ty, ini, nd.c, -1, nd.line)
    if k == NK_ASSIGN:
        let lhs = mo_cp(cx, nd.b, targs)
        let rhs = mo_cp(cx, nd.c, targs)
        return mk(cx, NK_ASSIGN, nd.sidx, nd.a, lhs, rhs, nd.d, nd.line)
    if k == NK_IF:
        let cond = mo_cp(cx, nd.a, targs)
        let body = mo_cp_chain(cx, nd.b, targs)
        let alt = mo_cp_chain(cx, nd.c, targs)
        return mk(cx, NK_IF, nd.sidx, cond, body, alt, nd.d, nd.line)
    if k == NK_ELSE:
        let body2 = mo_cp_chain(cx, nd.b, targs)
        let next = mo_cp_chain(cx, nd.c, targs)
        return mk(cx, NK_ELSE, nd.sidx, nd.a, body2, next, nd.d, nd.line)
    if k == NK_WHILE:
        let cond2 = mo_cp(cx, nd.a, targs)
        let body3 = mo_cp_chain(cx, nd.b, targs)
        return mk(cx, NK_WHILE, nd.sidx, cond2, body3, -1, nd.d, nd.line)
    if k == NK_FOR:
        let from = mo_cp(cx, nd.a, targs)
        let to2 = mo_cp(cx, nd.b, targs)
        let body4 = mo_cp_chain(cx, nd.c, targs)
        return mk(cx, NK_FOR, nd.sidx, from, to2, body4, nd.d, nd.line)
    if k == NK_RET:
        let e = mo_cp(cx, nd.a, targs)
        return mk(cx, NK_RET, nd.sidx, e, -1, -1, nd.d, nd.line)
    if k == NK_BIN:
        let l = mo_cp(cx, nd.b, targs)
        let r = mo_cp(cx, nd.c, targs)
        return mk(cx, NK_BIN, nd.sidx, nd.a, l, r, nd.d, nd.line)
    if k == NK_UN:
        let o = mo_cp(cx, nd.b, targs)
        return mk(cx, NK_UN, nd.sidx, nd.a, o, -1, nd.d, nd.line)
    if k == NK_ADDR:
        let o2 = mo_cp(cx, nd.a, targs)
        return mk(cx, NK_ADDR, nd.sidx, o2, nd.b, -1, nd.d, nd.line)
    if k == NK_DEREF:
        let o3 = mo_cp(cx, nd.a, targs)
        return mk(cx, NK_DEREF, nd.sidx, o3, -1, -1, nd.d, nd.line)
    if k == NK_FIELD:
        let b2 = mo_cp(cx, nd.a, targs)
        return mk(cx, NK_FIELD, nd.sidx, b2, -1, -1, nd.d, nd.line)
    if k == NK_INDEX:
        let b3 = mo_cp(cx, nd.a, targs)
        let ix = mo_cp(cx, nd.b, targs)
        return mk(cx, NK_INDEX, nd.sidx, b3, ix, -1, nd.d, nd.line)
    if k == NK_CALL:
        let args = mo_cp_chain(cx, nd.a, targs)
        let ta = mo_cp_chain(cx, nd.b, targs)
        return mk(cx, NK_CALL, nd.sidx, args, ta, -1, nd.d, nd.line)
    if k == NK_STRUCTLIT:
        let args2 = mo_cp_chain(cx, nd.a, targs)
        return mk(cx, NK_STRUCTLIT, nd.sidx, args2, -1, -1, nd.d, nd.line)
    if k == NK_GENLIT:
        let args3 = mo_cp_chain(cx, nd.a, targs)
        let ta2 = mo_cp_chain(cx, nd.b, targs)
        return mk(cx, NK_GENLIT, nd.sidx, args3, ta2, -1, nd.d, nd.line)
    if k == NK_LISTLIT:
        let et = mo_norm(cx, mo_sub(cx, nd.a, targs))
        return mk(cx, NK_LISTLIT, nd.sidx, et, -1, -1, nd.d, nd.line)
    if k == NK_ARRLIT:
        let els = mo_cp_chain(cx, nd.a, targs)
        return mk(cx, NK_ARRLIT, nd.sidx, els, -1, -1, nd.d, nd.line)
    if k == NK_MATCH:
        let me = mo_cp(cx, nd.a, targs)
        let cases = mo_cp_chain(cx, nd.b, targs)
        return mk(cx, NK_MATCH, nd.sidx, me, cases, -1, nd.d, nd.line)
    if k == NK_CASE:
        let cbody = mo_cp_chain(cx, nd.a, targs)
        let cbinds = mo_cp_chain(cx, nd.b, targs)
        return mk(cx, NK_CASE, nd.sidx, cbody, cbinds, -1, nd.d, nd.line)
    return mk(cx, k, nd.sidx, nd.a, nd.b, nd.c, nd.d, nd.line)

fn mo_cp_chain(cx: &mut Cx, head: int, targs: int) -> int:
    let mut nhead = -1
    let mut ntail = -1
    let mut n = head
    while n >= 0:
        let nxt = cx.nodes[n].nx
        let c = mo_cp(cx, n, targs)
        if nhead < 0:
            nhead = c
        else:
            set_nx(cx, ntail, c)
        ntail = c
        n = nxt
    return nhead

fn mo_cp_params(cx: &mut Cx, head: int, targs: int) -> int:
    let mut nhead = -1
    let mut ntail = -1
    let mut n = head
    while n >= 0:
        let nd = cx.nodes[n]
        let mut ty = nd.a
        if ty != 0:
            ty = mo_norm(cx, mo_sub(cx, ty, targs))
        let c = mk(cx, NK_PARAM, nd.sidx, ty, -1, nd.d, -1, nd.line)
        if nhead < 0:
            nhead = c
        else:
            set_nx(cx, ntail, c)
        ntail = c
        n = nd.nx
    return nhead

fn mo_inst(cx: &mut Cx, decl: int, targs: int, line: int) -> int:
    let mut tag = to_str("")
    let mut a = targs
    while a >= 0:
        let at = cx.nodes[a].a
        tag += to_str("_") + mo_tag(cx, at)
        a = cx.nodes[a].nx
    let tagi = add_str(cx, clone(&tag))
    let have = inst_find(cx, decl, tagi)
    if have >= 0:
        return have
    let f = mo_find_decl(cx, decl)
    if f < 0:
        return decl
    let fnd = cx.nodes[f]
    let params = mo_cp_params(cx, fnd.b, targs)
    let mut ret = fnd.a
    if ret != 0:
        ret = mo_norm(cx, mo_sub(cx, ret, targs))
    let body = mo_cp_chain(cx, fnd.c, targs)
    let name = mo_new_name(cx, decl, &tag)
    let nf = mk_ex(cx, NK_FN, name, ret, params, body, fnd.d, line, -1)
    push(&mut cx.minsts, MInst(decl, tagi, name))
    push(&mut cx.instfn, nf)
    mo_flush(cx)
    return name

fn mo_bind(cx: &mut Cx, map: &mut list[int], pos: int, t: int, line: int):
    if pos < 0 or pos >= len(map):
        return
    if map[pos] == -1:
        map[pos] = t
        return
    if map[pos] != t:
        let want = ty_name(cx, map[pos])
        let got = ty_name(cx, t)
        err(cx, line, to_str("[0101] mismatched types: expected `") + want
               + to_str("`, found `") + got + to_str("`"))
        map[pos] = t

fn mo_unify(cx: &mut Cx, pty: int, aty: int, map: &mut list[int], line: int):
    if pty == TY_ERR or aty == TY_ERR or aty == TY_VOID:
        return
    if is_tp(pty):
        mo_bind(cx, map, tp_pos(pty), aty, line)
        return
    if is_mref(pty) and is_ref(aty):
        mo_unify(cx, ref_inner(pty), ref_inner(aty), map, line)
        return
    if is_ref(pty) and is_ref(aty):
        mo_unify(cx, ref_inner(pty), ref_inner(aty), map, line)
        return
    if is_list(pty) and is_list(aty):
        mo_unify(cx, list_elem(pty), list_elem(aty), map, line)
        return
    if is_arr(pty) and is_arr(aty):
        mo_unify(cx, arr_elem(cx, pty), arr_elem(cx, aty), map, line)
        return
    if is_ginst(pty) and is_ginst(aty):
        let i1 = gi_index(pty)
        let i2 = gi_index(aty)
        if i1 < len(&cx.ginsts) and i2 < len(&cx.ginsts):
            if cx.ginsts[i1].gsidx == cx.ginsts[i2].gsidx:
                let mut p = cx.ginsts[i1].args
                let mut q = cx.ginsts[i2].args
                while p >= 0 and q >= 0:
                    let pt = cx.nodes[p].a
                    let at = cx.nodes[q].a
                    mo_unify(cx, pt, at, map, line)
                    p = cx.nodes[p].nx
                    q = cx.nodes[q].nx
        return
    if is_ginst(pty) and is_struct(aty):
        let gi = gi_index(pty)
        if gi < len(&cx.ginsts):
            let gsn2 = cx.ginsts[gi].gsidx
            let gsi2 = gstruct_find(cx, gsn2)
            let si2 = struct_index(aty)
            if gsi2 >= 0 and si2 < len(&cx.structs):
                let mut f1 = cx.gstructs[gsi2].fields
                let mut f2 = cx.structs[si2].fields
                while f1 >= 0 and f2 >= 0:
                    let t1 = cx.nodes[f1].a
                    let t2 = cx.nodes[f2].a
                    mo_unify(cx, t1, t2, map, line)
                    f1 = cx.nodes[f1].nx
                    f2 = cx.nodes[f2].nx
        return
    if is_struct(pty) and is_struct(aty):
        let s1 = struct_index(pty)
        let s2 = struct_index(aty)
        if s1 != s2:
            mo_unify_fields(cx, s1, s2, map, line)
        return

fn mo_unify_fields(cx: &mut Cx, s1: int, s2: int, map: &mut list[int], line: int):
    if s1 < 0 or s2 < 0:
        return
    if s1 >= len(&cx.structs) or s2 >= len(&cx.structs):
        return
    let mut f1 = cx.structs[s1].fields
    let mut f2 = cx.structs[s2].fields
    while f1 >= 0 and f2 >= 0:
        let t1 = cx.nodes[f1].a
        let t2 = cx.nodes[f2].a
        mo_unify(cx, t1, t2, map, line)
        f1 = cx.nodes[f1].nx
        f2 = cx.nodes[f2].nx

fn mo_targs_from_map(cx: &mut Cx, map: &list[int], ntp: int, line: int,
                     what: str, kind: &str) -> int:
    let mut head = -1
    let mut tail = -1
    let mut i = 0
    let mut bad = false
    while i < ntp:
        let t = map[i]
        if t == -1:
            if not bad:
                let p = i
                let mut pn = to_str("T")
                if p < len(&cx.tpnames):
                    pn = text(&cx, cx.tpnames[p])
                let mut nm = clone(&what)
                let mut c0 = dg_last_col(&cx.src, line, &nm)
                let mut l0 = len(&nm)
                let lt0 = dg_line_text(&cx.src, line)
                let mut px = c0 + len(&nm)
                while px <= len(&lt0):
                    if char_at(&lt0, px - 1) == 40:
                        c0 = px - len(&nm)
                        l0 = len(&nm) + 2
                        px = len(&lt0) + 2
                    else:
                        px += 1
                let mut m0 = to_str("cannot infer type parameter `") + clone(&pn)
                m0 += to_str("` for ") + clone(&kind) + to_str(" `") + clone(&nm) + to_str("`")
                if c0 < 0:
                    c0 = dg_first_nb(&lt0)
                    l0 = 1
                err_span(cx, line, to_str("0101"), m0, c0, l0,
                            to_str("type cannot be inferred from the arguments"),
                            to_str("pass an argument whose type determines `") + pn + to_str("`"))
            bad = true
        let n = mk(cx, NK_TARG, -1, t, -1, -1, -1, line)
        if head < 0:
            head = n
        else:
            set_nx(cx, tail, n)
        tail = n
        i += 1
    if bad:
        return -1
    return head

fn mo_pre_type(cx: &mut Cx, t: int) -> int:
    if t == 0 or t == TY_ERR:
        return t
    if has_tp(t):
        return t
    if is_ginst(t):
        let i = gi_index(t)
        if i < len(&cx.ginsts):
            let garg = cx.ginsts[i].args
            if mo_has_tp_args(cx, garg):
                return t
        return mo_norm(cx, t)
    if is_list(t):
        let el3 = mo_pre_type(cx, list_elem(t))
        return reg_list(cx, el3)
    if is_mref(t) or is_ref(t):
        return t
    return t

fn mo_pre(cx: &mut Cx, prog: int):
    cx.prog = prog
    let mut i = 0
    while i < len(&cx.nodes):
        let k = cx.nodes[i].k
        if k == NK_LET or k == NK_PARAM or k == NK_FIELDDECL:
            let t = cx.nodes[i].a
            let nt = mo_pre_type(cx, t)
            if nt != t:
                cx.nodes[i].a = nt
        elif k == NK_FN:
            let rt = cx.nodes[i].a
            let nrt = mo_pre_type(cx, rt)
            if nrt != rt:
                cx.nodes[i].a = nrt
        i += 1
    let mut g = 0
    while g < len(&cx.globals):
        let gt = cx.globals[g].ty
        let ngt = mo_pre_type(cx, gt)
        if ngt != gt:
            cx.globals[g].ty = ngt
        g += 1
    mo_flush(cx)


fn ty_tag(cx: &Cx, t: int) -> str:
    if is_mref(t):
        return to_str("M") + ty_tag(cx, ref_inner(t))
    if is_ref(t):
        return to_str("R") + ty_tag(cx, ref_inner(t))
    if t == TY_INT:
        return to_str("i")
    if t == TY_BOOL:
        return to_str("b")
    if t == TY_FLOAT:
        return to_str("f")
    if t == TY_STR:
        return to_str("s")
    if is_struct(t):
        let si = struct_index(t)
        if si < len(&cx.structs):
            return to_str("S") + cname(cx, cx.structs[si].sidx)
        return to_str("Sx")
    if is_list(t):
        return to_str("L") + ty_tag(cx, list_elem(t))
    if is_arr(t):
        let ae = arr_elem(cx, t)
        let an = arr_len(cx, t)
        return to_str("A") + ty_tag(cx, ae) + to_str("_") + to_str(an)
    return to_str("x")

fn cty(cx: &Cx, t: int) -> str:
    if is_mref(t):
        let innerm = ref_inner(t)
        if innerm == TY_STR:
            return to_str("fstr")
        let basem = cty(cx, innerm)
        return basem + to_str(" *")
    if is_ref(t):
        let innerr = ref_inner(t)
        if innerr == TY_STR:
            return to_str("fstr")
        let baser = cty(cx, innerr)
        return to_str("const ") + baser + to_str(" *")
    if t == TY_INT:
        return to_str("int64_t")
    if t == TY_BOOL:
        return to_str("bool")
    if t == TY_FLOAT:
        return to_str("double")
    if t == TY_STR:
        return to_str("fstr")
    if t == TY_VOID:
        return to_str("void")
    if is_struct(t):
        let si = struct_index(t)
        if si < len(&cx.structs):
            return to_str("cf_") + cname(cx, cx.structs[si].sidx)
        return to_str("int64_t")
    if is_list(t):
        return to_str("cfl_") + ty_tag(cx, list_elem(t))
    if is_arr(t):
        return to_str("cfa_") + ty_tag(cx, t)
    return to_str("int64_t")

fn iname(op: int) -> str:
    if op == OP_PLUS:
        return to_str("fi_add")
    if op == OP_MINUS:
        return to_str("fi_sub")
    if op == OP_STAR:
        return to_str("fi_mul")
    if op == OP_SLASH:
        return to_str("fi_div")
    return to_str("fi_mod")

fn arg_ok(at: int, want: int) -> bool:
    if at == want:
        return true
    if at == TY_ERR or want == TY_ERR:
        return true
    if is_ref(want) and not is_mref(want) and is_mref(at):
        return ref_inner(at) == ref_inner(want)
    return false

fn resolve_sym(cx: &mut Cx, sidx: int) -> int:
    let s = find_sym(cx, sidx)
    if s >= 0:
        return s
    let cm = cx.cur_mod
    if cm != 0:
        let q = qualified_with(cx, sidx, cm)
        return find_sym(cx, q)
    return -1

fn resolve_const(cx: &mut Cx, sidx: int) -> int:
    let ci = const_find(cx, sidx)
    if ci >= 0:
        return ci
    let cm2 = cx.cur_mod
    if cm2 != 0:
        let q2 = qualified_with(cx, sidx, cm2)
        return const_find(cx, q2)
    return -1

fn find_sym(cx: &Cx, name: int) -> int:
    let mut i = 0
    while i < len(&cx.syms):
        if cx.syms[i].sidx == name:
            return i
        i += 1
    return -1

fn find_var(cx: &Cx, name: int) -> int:
    let mut i = len(&cx.vars) - 1
    while i >= 0:
        if cx.vars[i].sidx == name:
            return i
        i -= 1
    return -1

fn declare(cx: &mut Cx, name: int, ty: int, ismut: int):
    push(&mut cx.vars, Var(name, ty, ismut, 0, 0, 0))

fn restore(cx: &mut Cx, base: int):
    while len(&cx.vars) > base:
        pop(&mut cx.vars)

fn arg_needle(cx: &Cx, n: int) -> str:
    if n < 0:
        return to_str("")
    let nd = cx.nodes[n]
    if nd.k == NK_STRLIT:
        return to_str("\"") + text(cx, nd.sidx) + to_str("\"")
    if nd.k == NK_INTLIT:
        return to_str(nd.a)
    if nd.k == NK_FLOATLIT or nd.k == NK_NAME:
        return text(cx, nd.sidx)
    return to_str("")

fn want_ty_name(cx: &Cx, t: int) -> str:
    if is_ref(t):
        if is_mref(t):
            return to_str("&'a mut ") + ty_name(cx, ref_inner(t))
        return to_str("&'a ") + ty_name(cx, ref_inner(t))
    return ty_name(cx, t)

fn need_mut_list(cx: &mut Cx, nm: str, argn: int, got: int, line: int, help: str, full: int):
    let mut shown = ty_show(cx, argn, got)
    if full >= 0:
        shown = ty_show(cx, argn, full)
    let mut msg = to_str("`") + clone(&nm) + to_str("` needs a mutable list: expected `&mut list[T]`, found `")
    msg += shown + to_str("`")
    let c0 = dg_call_arg_col(&cx.src, line, &nm)
    let l0 = dg_call_arg_len(&cx.src, line, &nm)
    err_span(cx, line, to_str("0101"), msg, c0, l0, to_str("not a mutable borrow of a list"), help)

fn mismatch_arg(cx: &mut Cx, n: int, line: int, want_ty: int, got: int):
    if got == TY_ERR or want_ty == TY_ERR:
        return
    let want = want_ty_name(cx, want_ty)
    let gotn = ty_show(cx, n, got)
    let mut w_inner = want_ty
    if is_ref(w_inner):
        w_inner = ref_inner(w_inner)
    let mut g_inner = got
    if is_ref(g_inner):
        g_inner = ref_inner(g_inner)
    let mut hk = 0
    if is_ref(got) and g_inner == w_inner:
        hk = 2
    elif is_ref(want_ty) and g_inner == w_inner:
        hk = 1
        if is_mref(want_ty):
            hk = 6
    elif want_ty == TY_FLOAT and got == TY_INT:
        hk = 3
    elif want_ty == TY_INT and got == TY_FLOAT:
        hk = 4
    let mut c0 = -1
    let mut l0 = 1
    if n >= 0:
        let nd = cx.nodes[n]
        if nd.k == NK_STRLIT:
            let q = to_str("\"") + text(cx, nd.sidx) + to_str("\"")
            c0 = dg_find_col(&cx.src, line, &q)
            l0 = len(&q)
        elif nd.k == NK_NAME:
            let nm = text(cx, nd.sidx)
            c0 = dg_arg_col(&cx.src, line, &nm)
            l0 = len(&nm)
        elif nd.k == NK_FLOATLIT:
            let nt = text(cx, nd.sidx)
            c0 = dg_arg_col(&cx.src, line, &nt)
            l0 = len(&nt)
        elif nd.k == NK_INTLIT:
            let nt = to_str(nd.a)
            c0 = dg_arg_col(&cx.src, line, &nt)
            l0 = len(&nt)
    if c0 < 0:
        err_mismatch(cx, line, want, gotn, 3, hk)
        return
    err_mismatch_pos(cx, line, want, gotn, c0, l0, hk)

fn want_arg(cx: &mut Cx, n: int, line: int, want: str, want_ty: int, got: int):
    if got == TY_ERR:
        return
    let gotn = ty_show(cx, n, got)
    let mut hk = 0
    if is_ref(got) and ref_inner(got) == want_ty:
        hk = 2
    elif got == TY_STR and is_ref(want_ty):
        hk = 1
    elif want_ty == TY_FLOAT and got == TY_INT:
        hk = 3
    elif want_ty == TY_INT and got == TY_FLOAT:
        hk = 4
    let mut c0 = -1
    let mut l0 = 1
    if n >= 0:
        let nd = cx.nodes[n]
        if nd.k == NK_STRLIT:
            let q = to_str("\"") + text(cx, nd.sidx) + to_str("\"")
            c0 = dg_find_col(&cx.src, line, &q)
            l0 = len(&q)
        elif nd.k == NK_NAME:
            let nm = text(cx, nd.sidx)
            c0 = dg_arg_col(&cx.src, line, &nm)
            l0 = len(&nm)
        elif nd.k == NK_FLOATLIT:
            let nt = text(cx, nd.sidx)
            c0 = dg_arg_col(&cx.src, line, &nt)
            l0 = len(&nt)
        elif nd.k == NK_INTLIT:
            let nt = to_str(nd.a)
            c0 = dg_arg_col(&cx.src, line, &nt)
            l0 = len(&nt)
    if c0 < 0:
        err_mismatch(cx, line, want, gotn, 3, hk)
        return
    err_mismatch_pos(cx, line, want, gotn, c0, l0, hk)

fn err_expect(cx: &mut Cx, line: int, what: str, want: str, got: int):
    let g = ty_name(&cx, got)
    err(cx, line, what + to_str(": expected ") + want + to_str(", found ") + g)

fn arg_ty(cx: &mut Cx, head: int, i: int) -> int:
    let mut k = 0
    let mut a = head
    while a >= 0:
        if k == i:
            return type_of(cx, a)
        k += 1
        a = cx.nodes[a].nx
    return TY_ERR

fn plural(n: int, one: str, many: str) -> str:
    if n == 1:
        return one
    return many

fn arg_node(cx: &Cx, head: int, i: int) -> int:
    let mut k = 0
    let mut a = head
    while a >= 0:
        if k == i:
            return a
        k += 1
        a = cx.nodes[a].nx
    return -1

fn ty_show(cx: &mut Cx, n: int, t: int) -> str:
    if t == TY_STR and n >= 0:
        if cx.nodes[n].k == NK_STRLIT:
            return to_str("&str")
    return ty_name(cx, t)

fn err_arity(cx: &mut Cx, line: int, nm: str, want: int, got: int):
    let aw = plural(want, to_str(" argument"), to_str(" arguments"))
    let gw = plural(got, to_str(" was"), to_str(" were"))
    let mut msg = to_str("function `") + clone(&nm) + to_str("` takes ") + to_str(want) + aw
    msg += to_str(" but ") + to_str(got) + gw + to_str(" supplied")
    let cd3 = to_str("0103")
    if dg_dup(cx, line, &cd3, &msg) == 1:
        return
    err_at(cx, line, to_str("0103"), msg, 1, to_str("wrong number of arguments"), to_str(""))
    let nid = add_str(cx, clone(&nm))
    let si = find_sym(cx, nid)
    if si >= 0:
        let dl = cx.syms[si].line
        let dc = dg_fn_col(&cx.src, dl)
        let nl = len(&nm)
        let mut dt = to_str("function `") + nm + to_str("` defined here")
        diag_note(cx, dl, dc, nl, dt)

fn plural2(n: int) -> str:
    if n == 1:
        return to_str(" element")
    return to_str(" elements")


const CE_MININT = -9223372036854775807 - 1

fn sp_leaf_text(cx: &Cx, n: int) -> str:
    let nd = cx.nodes[n]
    if nd.k == NK_NAME:
        return text(cx, nd.sidx)
    if nd.k == NK_INTLIT:
        return to_str(nd.a)
    return to_str("")

fn sp_col(cx: &Cx, n: int, from: int) -> int:
    if n < 0:
        return -1
    let nd = cx.nodes[n]
    if nd.k == NK_NAME or nd.k == NK_INTLIT:
        let tx = dg_line_text(&cx.src, nd.line)
        let t = sp_leaf_text(cx, n)
        return lt_find_from(&tx, &t, from)
    if nd.k == NK_BIN or nd.k == NK_UN:
        return sp_col(cx, nd.b, from)
    return -1

fn sp_end(cx: &Cx, n: int, from: int) -> int:
    if n < 0:
        return -1
    let nd = cx.nodes[n]
    if nd.k == NK_NAME or nd.k == NK_INTLIT:
        let c = sp_col(cx, n, from)
        if c < 0:
            return -1
        let t = sp_leaf_text(cx, n)
        return c + len(&t)
    if nd.k == NK_BIN:
        return sp_end(cx, nd.c, sp_col(cx, nd.b, from))
    return -1

fn ce_has(cx: &Cx, n: int) -> int:
    if n < 0:
        return 0
    let nd = cx.nodes[n]
    if nd.k == NK_INTLIT:
        return 1
    if nd.k == NK_NAME:
        if const_lookup(cx, nd.sidx, cx.modpfx) >= 0:
            return 1
        let vi = find_var(cx, nd.sidx)
        if vi >= 0 and cx.vars[vi].chas == 1:
            return 1
        return 0
    if nd.k == NK_UN:
        return ce_has(cx, nd.b)
    if nd.k == NK_BIN:
        let op = nd.a
        let ok = op == OP_PLUS or op == OP_MINUS or op == OP_STAR or op == OP_SLASH or op == OP_PERCENT
        if ok and ce_has(cx, nd.b) == 1 and ce_has(cx, nd.c) == 1:
            return 1
    return 0

fn ce_val(cx: &Cx, n: int) -> int:
    if n < 0:
        return 0
    let nd = cx.nodes[n]
    if nd.k == NK_INTLIT:
        return nd.a
    if nd.k == NK_NAME:
        let ci = const_lookup(cx, nd.sidx, cx.modpfx)
        if ci >= 0:
            return cx.consts[ci].val
        let vi = find_var(cx, nd.sidx)
        if vi >= 0:
            return cx.vars[vi].cval
        return 0
    if nd.k == NK_UN:
        return 0 - ce_val(cx, nd.b)
    if nd.k == NK_BIN:
        let a1 = ce_val(cx, nd.b)
        let b1 = ce_val(cx, nd.c)
        let op = nd.a
        if op == OP_PLUS:
            return wrap_add(a1, b1)
        if op == OP_MINUS:
            return wrap_sub(a1, b1)
        if op == OP_STAR:
            return wrap_mul(a1, b1)
        if op == OP_SLASH:
            if b1 == 0:
                return 0
            return a1 / b1
        if op == OP_PERCENT:
            if b1 == 0:
                return 0
            return a1 % b1
        return 0
    return 0

fn ce_over(cx: &Cx, n: int) -> int:
    let nd = cx.nodes[n]
    let op = nd.a
    if not (op == OP_PLUS or op == OP_MINUS or op == OP_STAR):
        return 0
    if ce_has(cx, nd.b) == 0 or ce_has(cx, nd.c) == 0:
        return 0
    let a1 = ce_val(cx, nd.b)
    let b1 = ce_val(cx, nd.c)
    if op == OP_PLUS:
        let r = wrap_add(a1, b1)
        if b1 > 0 and r < a1:
            return 1
        if b1 < 0 and r > a1:
            return 1
        return 0
    if op == OP_MINUS:
        let r2 = wrap_sub(a1, b1)
        if b1 < 0 and r2 < a1:
            return 1
        if b1 > 0 and r2 > a1:
            return 1
        return 0
    if a1 == 0 or b1 == 0:
        return 0
    if a1 == -1 and b1 == CE_MININT:
        return 1
    if b1 == -1 and a1 == CE_MININT:
        return 1
    let r3 = wrap_mul(a1, b1)
    if r3 / b1 != a1:
        return 1
    return 0

fn type_bin(cx: &mut Cx, n: int) -> int:
    let nd = cx.nodes[n]
    let op = nd.a
    let l = type_of(cx, nd.b)
    let r = type_of(cx, nd.c)
    let on = op_name(op)
    if l == TY_ERR or r == TY_ERR:
        return TY_ERR
    if (op == OP_SLASH or op == OP_PERCENT) and r == TY_INT:
        if ce_has(cx, nd.c) == 1 and ce_val(cx, nd.c) == 0:
            let ds = sp_leaf_text(cx, nd.c)
            let mut c0 = -1
            let mut l0 = 1
            if len(&ds) > 0:
                c0 = dg_last_col(&cx.src, nd.line, &ds)
                l0 = len(&ds)
            if c0 < 0:
                let a0c = sp_col(cx, n, 0)
                let a0e = sp_end(cx, n, 0)
                c0 = a0c + 1
                l0 = a0e - a0c
            err_span(cx, nd.line, to_str("0403"), to_str("division by zero"), c0, l0,
                        to_str("the divisor is the constant 0"),
                        to_str("check the divisor before dividing: `if d != 0:`"))
            return TY_ERR
    if l == TY_INT and r == TY_INT:
        if ce_over(cx, n) == 1:
            let c0b = sp_col(cx, n, 0)
            let c1b = sp_end(cx, n, 0)
            if c0b >= 0 and c1b > c0b:
                let tx = dg_line_text(&cx.src, nd.line)
                let etxt = substr(&tx, c0b, c1b)
                let mut m1 = to_str("integer overflow in constant expression `") + etxt + to_str("`")
                err_span(cx, nd.line, to_str("0402"), m1, c0b + 1, c1b - c0b,
                            to_str("result does not fit in `int` (-9223372036854775808 .. 9223372036854775807)"),
                            to_str("use `wrap_add` / `wrap_sub` / `wrap_mul` if wrap-around is intended, or use smaller values"))
            return TY_ERR
    if op == OP_AND or op == OP_OR:
        if l != TY_BOOL:
            err_expect(cx, nd.line, to_str("the left side of `") + on + to_str("`"), to_str("bool"), l)
            return TY_ERR
        if r != TY_BOOL:
            err_expect(cx, nd.line, to_str("the right side of `") + on + to_str("`"), to_str("bool"), r)
            return TY_ERR
        return TY_BOOL
    if is_cmp(op):
        if deref_ty(l) == TY_STR and deref_ty(r) == TY_STR:
            if op == OP_EQ or op == OP_NE:
                return TY_BOOL
            let ln3 = ty_show(cx, nd.b, l)
            let rn3 = ty_show(cx, nd.c, r)
            err_at(cx, nd.line, to_str("0101"),
                      to_str("cannot apply `") + on + to_str("` to `") + ln3 + to_str("` and `") + rn3 + to_str("`"),
                      2, to_str("invalid operands"),
                      to_str("strings support `+` (concatenate), `==` and `!=`"))
            return TY_ERR
        if l == TY_INT and r == TY_INT:
            return TY_BOOL
        if l == TY_FLOAT and r == TY_FLOAT:
            return TY_BOOL
        if l == TY_BOOL and r == TY_BOOL and (op == OP_EQ or op == OP_NE):
            return TY_BOOL
        let ln = ty_name(&cx, l)
        let rn = ty_name(&cx, r)
        err(cx, nd.line, to_str("cannot compare ") + ln + to_str(" with ") + rn)
        return TY_ERR
    if op == OP_PLUS and deref_ty(l) == TY_STR and deref_ty(r) == TY_STR:
        return TY_STR
    if l == TY_INT and r == TY_INT:
        return TY_INT
    if l == TY_FLOAT and r == TY_FLOAT:
        return TY_FLOAT
    if deref_ty(l) == TY_STR or deref_ty(r) == TY_STR:
        let ln_ = ty_show(cx, nd.b, l)
        let rn_ = ty_show(cx, nd.c, r)
        let mut mm = to_str("cannot apply `") + clone(&on) + to_str("` to `") + clone(&ln_) + to_str("` and `") + clone(&rn_) + to_str("`")
        if bin_span(cx, nd.b, nd.c, &mm) == 1:
            return TY_ERR
        err_at(cx, nd.line, to_str("0101"),
                  to_str("cannot apply `") + on + to_str("` to `") + ln_ + to_str("` and `") + rn_ + to_str("`"),
                  2, to_str("invalid operands"),
                  to_str("convert numbers with `to_str(x)` before joining with a string"))
        return TY_ERR
    let ln2 = ty_name(&cx, l)
    let rn2 = ty_name(&cx, r)
    if (l == TY_INT and r == TY_FLOAT) or (l == TY_FLOAT and r == TY_INT):
        let lab = to_str("`") + clone(&ln2) + to_str("` on the left, `") + clone(&rn2) + to_str("` on the right")
        let mut mm8 = to_str("mismatched types: cannot apply `") + clone(&on) + to_str("` to `") + clone(&ln2)
        mm8 += to_str("` and `") + clone(&rn2) + to_str("`")
        let hh8 = to_str("CodeFun never converts numbers implicitly: use `to_float(...)` or `to_int(...)`")
        if bin_span_lab(cx, nd.b, nd.c, &mm8, &lab, hh8) == 1:
            return TY_ERR
        err_at(cx, nd.line, to_str("0101"),
                  to_str("mismatched types: cannot apply `") + on + to_str("` to `") + ln2
                  + to_str("` and `") + rn2 + to_str("`"), 2, lab,
                  to_str("CodeFun never converts numbers implicitly: use `to_float(...)` or `to_int(...)`"))
        return TY_ERR
    let lab2 = to_str("`") + clone(&ln2) + to_str("` on the left, `") + rn2 + to_str("` on the right")
    err_at(cx, nd.line, to_str("0101"),
              to_str("mismatched types: cannot apply `") + on + to_str("` to `") + ln2
              + to_str("` and `") + rn2 + to_str("`"), 0, lab2, to_str(""))
    return TY_ERR

fn bin_span(cx: &mut Cx, left: int, right: int, msg: &str) -> int:
    let lt = arg_needle(cx, left)
    let rt = arg_needle(cx, right)
    if len(&lt) == 0 or len(&rt) == 0:
        return 0
    let line = cx.nodes[right].line
    let lc = dg_find_col(&cx.src, line, &lt)
    let mut rc = dg_find_col_from(&cx.src, line, &rt, lc + len(&lt))
    if rc < 0:
        rc = dg_last_col(&cx.src, line, &rt)
    if rc < lc:
        return 0
    rc = rc + len(&rt) - 1
    let ln = rc - lc + 1
    err_span(cx, line, to_str("0101"), clone(msg), lc, ln, to_str("invalid operands"),
                to_str("convert numbers with `to_str(x)` before joining with a string"))
    return 1

fn bin_span_lab(cx: &mut Cx, left: int, right: int, msg: &str, lab: &str, help: str) -> int:
    let lt = arg_needle(cx, left)
    let rt = arg_needle(cx, right)
    if len(&lt) == 0 or len(&rt) == 0:
        return 0
    let line = cx.nodes[right].line
    let lc = dg_find_col(&cx.src, line, &lt)
    let mut rc = dg_find_col_from(&cx.src, line, &rt, lc + len(&lt))
    if rc < 0:
        rc = dg_last_col(&cx.src, line, &rt)
    if rc < lc:
        return 0
    rc = rc + len(&rt) - 1
    let ln = rc - lc + 1
    err_span(cx, line, to_str("0101"), clone(msg), lc, ln, clone(lab), help)
    return 1

fn type_un(cx: &mut Cx, n: int) -> int:
    let nd = cx.nodes[n]
    let t = type_of(cx, nd.b)
    if t == TY_ERR:
        return TY_ERR
    if nd.a == OP_NOT:
        if t != TY_BOOL:
            err_expect(cx, nd.line, to_str("`not`"), to_str("bool"), t)
            return TY_ERR
        return TY_BOOL
    if t == TY_INT or t == TY_FLOAT:
        return t
    err_expect(cx, nd.line, to_str("unary `-`"), to_str("int or float"), t)
    return TY_ERR

fn type_of(cx: &mut Cx, n: int) -> int:
    if n < 0:
        return TY_ERR
    let nd = cx.nodes[n]
    if nd.k == NK_INTLIT:
        return TY_INT
    if nd.k == NK_FLOATLIT:
        return TY_FLOAT
    if nd.k == NK_STRLIT:
        return mkref(TY_STR, 0)
    if nd.k == NK_BOOL:
        return TY_BOOL
    if nd.k == NK_NAME:
        let vi = find_var(cx, nd.sidx)
        if vi < 0:
            let gi = global_find(cx, nd.sidx)
            if gi >= 0:
                return cx.globals[gi].ty
            if resolve_const(cx, nd.sidx) >= 0:
                return TY_INT
            let vn = text(&cx, nd.sidx)
            let sv = resolve_sym(cx, nd.sidx)
            if sv >= 0:
                let c0 = dg_last_col(&cx.src, nd.line, &vn)
                let mut mf = to_str("`") + clone(&vn) + to_str("` is a function, not a value")
                let mut hf = to_str("call it like `") + clone(&vn) + to_str("(...)`")
                err_span(cx, nd.line, to_str("0102"), mf, c0, len(&vn),
                            to_str("functions must be called"), hf)
                return TY_ERR
            let mut vh2 = suggest_help(&cx, &vn, 0)
            if len(&vh2) == 0:
                vh2 = to_str("declare it first with `let ") + clone(&vn) + to_str(" = ...`")
            let mut msgv = to_str("cannot find value `") + clone(&vn) + to_str("` in this scope")
            let c0v = dg_last_col(&cx.src, nd.line, &vn)
            err_span(cx, nd.line, to_str("0102"), msgv, c0v, len(&vn), to_str("not found"), vh2)
            return TY_ERR
        return cx.vars[vi].ty
    if nd.k == NK_FIELD:
        let bt = deref_ty(type_of(cx, nd.a))
        if bt == TY_ERR:
            return TY_ERR
        if not is_struct(bt):
            let nm = ty_name(cx, bt)
            err(cx, nd.line, to_str("a ") + nm + to_str(" has no fields"))
            return TY_ERR
        let si = struct_index(bt)
        let f = field_at(cx, si, nd.sidx)
        if f < 0:
            let fnm = text(&cx, nd.sidx)
            let sname = cx.structs[si].sidx
            let snm = text(&cx, sname)
            let mut avail = to_str("available fields: ")
            let fh = cx.structs[si].fields
            let mut fp = fh
            let mut any = 0
            while fp >= 0:
                if any == 1:
                    avail += to_str(", ")
                avail += to_str("`") + text(&cx, cx.nodes[fp].sidx) + to_str("`")
                any = 1
                fp = cx.nodes[fp].nx
            let mut av2 = suggest_fields(&cx, &fnm, si, &avail)
            err_path(cx, nd.line, to_str("0101"),
                        to_str("no field `") + clone(&fnm) + to_str("` on struct `") + snm + to_str("`"),
                        &fnm, to_str("unknown field"), av2)
            return TY_ERR
        return cx.nodes[f].a
    if nd.k == NK_INDEX:
        let bt2 = deref_ty(type_of(cx, nd.a))
        if bt2 == TY_ERR:
            return TY_ERR
        if not is_list(bt2) and not is_arr(bt2):
            let nm2 = ty_name(cx, bt2)
            let mut msg6 = to_str("cannot index into a value of type `") + clone(&nm2) + to_str("`")
            let mut help6 = to_str("only arrays and lists can be indexed")
            let hh = to_str("use `char_at(&s, i)` to read a byte of a string")
            let bt = dg_line_text(&cx.src, nd.line)
            let bnm = arg_needle(cx, nd.a)
            let mut bc0 = dg_first_nb(&bt)
            if len(&bnm) > 0:
                bc0 = dg_find_col(&cx.src, nd.line, &bnm)
            let mut bl0 = 1
            let mut k8 = bc0 - 1
            while k8 < len(&bt):
                if char_at(&bt, k8) == 93:
                    bl0 = k8 - (bc0 - 1) + 1
                    k8 = len(&bt)
                else:
                    k8 += 1
            err_span(cx, nd.line, to_str("0101"), msg6, bc0, bl0, help6, hh)
            return TY_ERR
        if is_arr(bt2):
            let it3 = type_of(cx, nd.b)
            let ixn = cx.nodes[nd.b]
            let alen = arr_len(cx, bt2)
            if ixn.k == NK_INTLIT and ixn.a >= alen and it3 == TY_INT:
                let ins = to_str(ixn.a)
                let c0 = dg_last_col(&cx.src, nd.line, &ins)
                let mut m0 = to_str("index out of bounds: the index is ") + to_str(ixn.a)
                let mut lb = to_str("valid indexes are 0..") + to_str(alen - 1) + to_str(" (the array has ")
                lb += to_str(alen) + plural2(alen) + to_str(")")
                let mut hp = to_str("use an index below ") + to_str(alen) + to_str(", or check the length first")
                err_span(cx, nd.line, to_str("0401"), m0, c0, 1, lb, hp)
            elif it3 != TY_INT and it3 != TY_ERR:
                let inm = text(&cx, ixn.sidx)
                let c0 = dg_last_col(&cx.src, nd.line, &inm)
                let gs = ty_show(cx, nd.b, it3)
                let mut mm = to_str("mismatched types: expected `int`, found `") + clone(&gs) + to_str("`")
                let mut mm2 = to_str("expected `int`, found `") + clone(&gs) + to_str("`")
                err_span(cx, nd.line, to_str("0101"), mm, c0, 1, mm2, to_str(""))
            return arr_elem(cx, bt2)
        let it = type_of(cx, nd.b)
        if it != TY_INT and it != TY_ERR:
            let lxn = cx.nodes[nd.b]
            let mut inm2 = to_str("")
            if lxn.k == NK_NAME:
                inm2 = text(&cx, lxn.sidx)
            let mut c5 = -1
            if len(&inm2) > 0:
                c5 = dg_last_col(&cx.src, nd.line, &inm2)
            if c5 < 0:
                let lt5 = dg_line_text(&cx.src, nd.line)
                c5 = dg_first_nb(&lt5)
            let gs2 = ty_show(cx, nd.b, it)
            let mut m5 = to_str("mismatched types: expected `int`, found `") + clone(&gs2) + to_str("`")
            let mut l5 = to_str("expected `int`, found `") + gs2 + to_str("`")
            err_span(cx, nd.line, to_str("0101"), m5, c5, 1, l5, to_str(""))
        return list_elem(bt2)
    if nd.k == NK_ADDR:
        let inner = type_of(cx, nd.a)
        if nd.b == 1:
            let an = cx.nodes[nd.a]
            if an.k == NK_NAME:
                let avi = find_var(cx, an.sidx)
                if avi >= 0 and cx.vars[avi].ismut != 1 and not is_ref(cx.vars[avi].ty):
                    let anm = text(&cx, an.sidx)
                    let mut m4 = to_str("cannot borrow `") + clone(&anm) + to_str("` as mutable, as `")
                    m4 += clone(&anm) + to_str("` is not declared as mutable")
                    let cd4 = to_str("0204")
                    if dg_dup(cx, nd.line, &cd4, &m4) == 0:
                        let mut needle = to_str("&mut ") + clone(&anm)
                        if nd.d == 1:
                            needle = clone(&anm)
                        let mut h4 = to_str("declare it with `let mut ") + clone(&anm) + to_str("`")
                        err_needle(cx, nd.line, to_str("0204"), m4, &needle,
                                      to_str("cannot borrow as mutable"), h4)
                        let dl4 = dg_let_line(&cx.src, &anm, nd.line)
                        if dl4 > 0:
                            let nc4 = dg_var_col(&cx.src, dl4, &anm)
                            let mut nt4 = to_str("`") + clone(&anm) + to_str("` is declared immutable here")
                            diag_note(cx, dl4, nc4, len(&anm), nt4)
        if is_ref(inner):
            if nd.b == 1 and is_mref(inner):
                return mkref(ref_inner(inner), 1)
            return mkref(ref_inner(inner), 0)
        return mkref(inner, nd.b)
    if nd.k == NK_ARRLIT:
        let mut a2 = nd.a
        let mut el3 = TY_ERR
        if nd.d > 1:
            let mut esz = 8
            let e0 = type_of(cx, nd.a)
            if e0 == TY_BOOL:
                esz = 1
            let total = nd.d * esz
            if total > RES_MAX_ARRAY:
                let ltx = dg_line_text(&cx.src, nd.line)
                let c0 = dg_find(&ltx, "[")
                let mut ln0 = 1
                if c0 >= 0:
                    let mut e1 = len(&ltx) - 1
                    while e1 > c0:
                        if char_at(&ltx, e1) == 93:
                            ln0 = e1 - c0 + 1
                            e1 = c0
                        else:
                            e1 -= 1
                let mut m0 = to_str("array of ") + to_str(total) + to_str(" bytes is too large for the stack (limit 1048576 bytes)")
                err_span(cx, nd.line, to_str("0502"), m0, c0 + 1, ln0,
                            to_str("this would exhaust the stack"),
                            to_str("use a growable `list[T]` for large data"))
        let mut first = 1
        while a2 >= 0:
            let et3 = type_of(cx, a2)
            if first == 1 and is_ref(et3):
                let en = cx.nodes[a2]
                let mut tmp = to_str("")
                if en.k == NK_NAME:
                    tmp = text(&cx, en.sidx)
                else:
                    let stx = text(&cx, en.sidx)
                    tmp = stx
                let mut ec = -1
                if len(&tmp) > 0:
                    ec = dg_find_col(&cx.src, nd.line, &tmp)
                let mut tl0 = len(&tmp)
                if ec < 0:
                    let lt = dg_line_text(&cx.src, nd.line)
                    ec = dg_first_nb(&lt)
                    tl0 = 1
                err_span(cx, nd.line, to_str("0101"), to_str("references cannot be stored inside arrays"),
                            ec, tl0, to_str("reference element"), to_str(""))
            if first == 1:
                el3 = et3
                first = 0
            elif not arg_ok(et3, el3) and et3 != TY_ERR:
                let want3 = ty_name(cx, el3)
                let got3 = ty_show(cx, a2, et3)
                let ln3 = cx.nodes[a2].line
                err_mismatch(cx, ln3, want3, got3, 3, 0)
            a2 = cx.nodes[a2].nx
        if nd.d <= 0:
            return TY_ERR
        return mkarr(cx, el3, nd.d)
    if nd.k == NK_LISTLIT:
        return mklst(nd.a)
    if nd.k == NK_MCALL:
        return type_mcall(cx, n)
    if nd.k == NK_GENLIT:
        return type_genlit(cx, n)
    if nd.k == NK_STRUCTLIT:
        let si = struct_find(cx, nd.sidx)
        if si < 0:
            err_name(cx, nd.line, to_str("unknown struct `"), nd.sidx, to_str("`"))
            return TY_ERR
        check_struct_args(cx, nd.sidx, si, nd.a, nd.line)
        return TY_STRUCT_BASE + si
    if nd.k == NK_DEREF:
        let dt = type_of(cx, nd.a)
        if dt == TY_ERR:
            return TY_ERR
        if not is_ref(dt):
            let nm = ty_name(cx, dt)
            let inm = cx.nodes[nd.a]
            let mut txt = to_str("")
            if inm.k == NK_NAME:
                txt = text(&cx, inm.sidx)
            elif inm.k == NK_INTLIT:
                txt = to_str(inm.a)
            let mut star = to_str("*")
            if len(&txt) > 0:
                star = to_str("*") + clone(&txt)
            let mut c0 = -1
            if len(&txt) > 0:
                c0 = dg_find_col(&cx.src, nd.line, &star)
            let mut ln0 = len(&star)
            if c0 < 0:
                c0 = dg_find_col(&cx.src, nd.line, "*")
                ln0 = 1
            if c0 < 0:
                let lt = dg_line_text(&cx.src, nd.line)
                c0 = dg_first_nb(&lt)
            let mut m0 = to_str("cannot dereference a value of type `") + clone(&nm) + to_str("`")
            err_span(cx, nd.line, to_str("0101"), m0, c0, ln0,
                        to_str("only references (`&T`, `&mut T`) can be dereferenced"), to_str(""))
            return TY_ERR
        return ref_inner(dt)
    if nd.k == NK_BIN:
        return type_bin(cx, n)
    if nd.k == NK_UN:
        return type_un(cx, n)
    if nd.k == NK_CALL:
        return type_call(cx, n)
    return TY_ERR

fn printable(t: int) -> bool:
    let dt = deref_ty(t)
    if dt == TY_INT or dt == TY_BOOL or dt == TY_FLOAT or dt == TY_STR:
        return true
    return false

fn check_print_args(cx: &mut Cx, head: int):
    let mut a = head
    while a >= 0:
        let t = type_of(cx, a)
        let ln = cx.nodes[a].line
        if t == TY_VOID:
            err(cx, ln, to_str("print cannot print a call that returns nothing"))
        elif not printable(t) and t != TY_ERR:
            let nm = ty_name(cx, t)
            err(cx, ln, to_str("print cannot print a ") + nm)
        a = cx.nodes[a].nx

fn builtin_ret(cx: &mut Cx, n: int) -> int:
    let nd = cx.nodes[n]
    let nm = text(&cx, nd.sidx)
    let na = chain_len(cx, nd.a)
    let line = nd.line
    if nm == "print":
        check_print_args(cx, nd.a)
        return TY_VOID
    if nm == "push":
        if na != 2:
            err_arity(cx, line, nm, 2, na)
            return TY_VOID
        let at0 = arg_ty(cx, nd.a, 0)
        let lt = deref_ty(at0)
        if lt != TY_ERR and (not is_list(lt) or not is_mref(at0)):
            let an0 = arg_node(cx, nd.a, 0)
            need_mut_list(cx, nm, an0, lt, line, to_str("write `push(&mut v, x)` or `v.push(x)` where `v` is a `let mut` list"), at0)
            return TY_VOID
        if is_list(lt):
            let argn = arg_node(cx, nd.a, 1)
            let vt = arg_ty(cx, nd.a, 1)
            let el = list_elem(lt)
            if not arg_ok(vt, el) and vt != TY_ERR and el != TY_ERR:
                mismatch_arg(cx, argn, line, el, vt)
        return TY_VOID
    if nm == "clear":
        if na != 1:
            err_arity(cx, line, nm, 1, na)
            return TY_VOID
        let at3 = arg_ty(cx, nd.a, 0)
        let ct = deref_ty(at3)
        if ct != TY_ERR and (not is_list(ct) or not is_mref(at3)):
            let an3 = arg_node(cx, nd.a, 0)
            need_mut_list(cx, nm, an3, ct, line, to_str(""), at3)
        return TY_VOID
    if nm == "pop":
        if na != 1:
            err_arity(cx, line, nm, 1, na)
            return TY_INT
        let at2 = arg_ty(cx, nd.a, 0)
        let lt2 = deref_ty(at2)
        if lt2 != TY_ERR and (not is_list(lt2) or not is_mref(at2)):
            let an2 = arg_node(cx, nd.a, 0)
            need_mut_list(cx, nm, an2, lt2, line, to_str(""), at2)
            return TY_ERR
        if is_list(lt2):
            return list_elem(lt2)
        return TY_ERR
    if nm == "clone":
        if na != 1:
            err_arity(cx, line, nm, 1, na)
            return TY_INT
        return deref_ty(arg_ty(cx, nd.a, 0))
    if nm == "read_file":
        if na != 1:
            err_arity(cx, line, nm, 1, na)
            return TY_STR
        let t = arg_ty(cx, nd.a, 0)
        if deref_ty(t) != TY_STR and t != TY_ERR:
            err_expect(cx, line, to_str("read_file"), to_str("str"), deref_ty(t))
        return TY_STR
    if nm == "write_file":
        if na != 2:
            err_arity(cx, line, nm, 2, na)
            return TY_VOID
        let t0 = arg_ty(cx, nd.a, 0)
        if deref_ty(t0) != TY_STR and t0 != TY_ERR:
            err_expect(cx, line, to_str("the first argument of write_file"), to_str("str"), deref_ty(t0))
        let t1 = arg_ty(cx, nd.a, 1)
        if deref_ty(t1) != TY_STR and t1 != TY_ERR:
            err_expect(cx, line, to_str("the second argument of write_file"), to_str("str"), deref_ty(t1))
        return TY_VOID
    if nm == "assert":
        if na != 1:
            err_arity(cx, line, nm, 1, na)
            return TY_VOID
        let t = arg_ty(cx, nd.a, 0)
        if t != TY_BOOL and t != TY_ERR:
            err_expect(cx, line, to_str("assert"), to_str("bool"), t)
        return TY_VOID
    if nm == "len":
        if na != 1:
            err_arity(cx, line, nm, 1, na)
            return TY_INT
        let t = arg_ty(cx, nd.a, 0)
        let dt = deref_ty(t)
        if dt != TY_STR and not is_list(dt) and not is_arr(dt) and t != TY_ERR and dt != TY_ERR:
            let aa = arg_node(cx, nd.a, 0)
            let gotn2 = ty_show(cx, aa, dt)
            let mut msg7 = to_str("`len` expects a str, array, list or channel, found `") + clone(&gotn2) + to_str("`")
            let an7 = arg_needle(cx, aa)
            let nc7 = dg_arg_col(&cx.src, line, &an7)
            let nl7 = len(&an7)
            err_span(cx, line, to_str("0101"), msg7, nc7, nl7, to_str("no length"), to_str(""))
        return TY_INT
    if nm == "to_str":
        if na != 1:
            err_arity(cx, line, nm, 1, na)
            return TY_STR
        return TY_STR
    if nm == "to_float":
        if na != 1:
            err_arity(cx, line, nm, 1, na)
            return TY_FLOAT
        let af = nd.a
        let tf = arg_ty(cx, af, 0)
        if tf != TY_INT and tf != TY_ERR:
            want_arg(cx, af, line, to_str("int"), TY_INT, tf)
        return TY_FLOAT
    if nm == "sqrt" or nm == "fabs":
        if na != 1:
            err_arity(cx, line, nm, 1, na)
            return TY_FLOAT
        let af2 = nd.a
        let tf2 = arg_ty(cx, af2, 0)
        if tf2 != TY_FLOAT and tf2 != TY_ERR:
            want_arg(cx, af2, line, to_str("float"), TY_FLOAT, tf2)
        return TY_FLOAT
    if nm == "wrap_add" or nm == "wrap_sub" or nm == "wrap_mul":
        if na != 2:
            err_arity(cx, line, nm, 2, na)
            return TY_INT
        let w0 = nd.a
        let tw0 = arg_ty(cx, w0, 0)
        if tw0 != TY_INT and tw0 != TY_ERR:
            want_arg(cx, w0, line, to_str("int"), TY_INT, tw0)
        let w1 = cx.nodes[w0].nx
        let tw1 = arg_ty(cx, w0, 1)
        if tw1 != TY_INT and tw1 != TY_ERR:
            want_arg(cx, w1, line, to_str("int"), TY_INT, tw1)
        return TY_INT
    if nm == "sleep":
        if na != 1:
            err_arity(cx, line, nm, 1, na)
            return TY_VOID
        let sl = nd.a
        let ts = arg_ty(cx, sl, 0)
        if ts != TY_INT and ts != TY_ERR:
            want_arg(cx, sl, line, to_str("int"), TY_INT, ts)
        return TY_VOID
    if nm == "to_int":
        if na != 1:
            err_arity(cx, line, nm, 1, na)
            return TY_INT
        let a0 = nd.a
        let t = arg_ty(cx, a0, 0)
        if t != TY_FLOAT and t != TY_ERR:
            want_arg(cx, a0, line, to_str("float"), TY_FLOAT, t)
        return TY_INT
    if nm == "substr":
        if na != 3:
            err_arity(cx, line, nm, 3, na)
            return TY_STR
        let a2 = nd.a
        let t0 = arg_ty(cx, a2, 0)
        if deref_ty(t0) != TY_STR and t0 != TY_ERR:
            want_arg(cx, a2, line, to_str("&str"), mkref(TY_STR, 0), t0)
        let t1 = arg_ty(cx, nd.a, 1)
        if t1 != TY_INT and t1 != TY_ERR:
            err_expect(cx, line, to_str("the second argument of substr"), to_str("int"), t1)
        let t2 = arg_ty(cx, nd.a, 2)
        if t2 != TY_INT and t2 != TY_ERR:
            err_expect(cx, line, to_str("the third argument of substr"), to_str("int"), t2)
        return TY_STR
    if nm == "char_at":
        if na != 2:
            err_arity(cx, line, nm, 2, na)
            return TY_INT
        let a3 = nd.a
        let t0 = arg_ty(cx, a3, 0)
        if deref_ty(t0) != TY_STR and t0 != TY_ERR:
            want_arg(cx, a3, line, to_str("&str"), mkref(TY_STR, 0), t0)
        let t1 = arg_ty(cx, nd.a, 1)
        if t1 != TY_INT and t1 != TY_ERR:
            err_expect(cx, line, to_str("the second argument of char_at"), to_str("int"), t1)
        return TY_INT
    if nm == "abs":
        if na != 1:
            err_arity(cx, line, nm, 1, na)
            return TY_INT
        let a1 = nd.a
        let t = arg_ty(cx, a1, 0)
        if t != TY_INT and t != TY_ERR:
            want_arg(cx, a1, line, to_str("int"), TY_INT, t)
        return TY_INT
    if nm == "min" or nm == "max":
        if na != 2:
            err_arity(cx, line, nm, 2, na)
            return TY_INT
        let m0 = nd.a
        let t0 = arg_ty(cx, m0, 0)
        if t0 != TY_INT and t0 != TY_ERR:
            want_arg(cx, m0, line, to_str("int"), TY_INT, t0)
        let m1 = cx.nodes[m0].nx
        let t1 = arg_ty(cx, m0, 1)
        if t1 != TY_INT and t1 != TY_ERR:
            want_arg(cx, m1, line, to_str("int"), TY_INT, t1)
        return TY_INT
    return TY_NOT_BUILTIN

fn builtin_name(cx: &Cx, sidx: int) -> bool:
    let nm = text(cx, sidx)
    return bset(&nm)

fn is_builtin(cx: &mut Cx, n: int) -> bool:
    let nd = cx.nodes[n]
    let nm = text(&cx, nd.sidx)
    return bset(&nm)

fn bset(nm: &str) -> bool:
    if (nm == "print" or nm == "len" or nm == "to_str" or nm == "to_int" or nm == "substr"
        or nm == "char_at" or nm == "abs" or nm == "min" or nm == "max" or nm == "assert"
        or nm == "read_file" or nm == "write_file" or nm == "push" or nm == "pop"
        or nm == "clone" or nm == "clear" or nm == "to_float" or nm == "sqrt" or nm == "fabs"
        or nm == "wrap_add" or nm == "wrap_sub" or nm == "wrap_mul" or nm == "sleep"):
        return true
    return false

fn perm_has(cx: &Cx, kind: int) -> bool:
    let mut i = 0
    while i < len(&cx.permits):
        if cx.permits[i] == kind:
            return true
        i += 1
    return false

fn starts_with(s: &str, pre: &str) -> bool:
    if len(pre) == 0 or len(pre) > len(s):
        return false
    return substr(s, 0, len(pre)) == *pre

fn perm_covers(cx: &Cx, kind: int, path: str, line: int) -> int:
    let mut i = 0
    let mut seen = 0
    let mut pline = -1
    while i < len(&cx.permits):
        if cx.permits[i] == kind:
            seen = 1
            let ps = cx.permpaths[i]
            if ps >= 0:
                let ptx = text(&cx, ps)
                if starts_with(&path, &ptx):
                    return 1
                if pline < 0:
                    pline = cx.permlines[i]
            else:
                return 1
        i += 1
    if seen == 0:
        return 0
    return 2

fn perm_call_len(tx: &str, col: int) -> int:
    let mut depth = 0
    let mut k = col - 1
    while k < len(tx):
        let c = char_at(tx, k)
        if c == 40:
            depth += 1
        elif c == 41:
            depth -= 1
            if depth == 0:
                return k - (col - 1) + 1
        k += 1
    return len(tx) - col + 1

fn emit_perm_kind(cx: &mut Cx, nm: str, kind: int, line: int):
    let mut msg = to_str("permission denied: `") + clone(&nm)
    msg += to_str("` requires the `") + perm_kind_name(kind) + to_str("` permission")
    let mut h = to_str("declare it at the top of the main file, e.g. `permit ")
    h += perm_kind_name(kind) + to_str(" \"data/\"`")
    let cl = dg_find_col(&cx.src, line, &nm)
    let tx = dg_line_text(&cx.src, line)
    let clen = perm_call_len(&tx, cl)
    err_span(cx, line, to_str("0601"), msg, cl, clen,
                to_str("file access is denied by default"), h)

fn emit_perm_path(cx: &mut Cx, path: &str, kind: int, line: int):
    let kn = perm_kind_name(kind)
    let mut msg = to_str("permission denied: path \"") + path
    msg += to_str("\" is outside the permitted `") + clone(&kn) + to_str("` locations")
    let mut lab = to_str("not covered by any `permit ") + clone(&kn) + to_str("` declaration")
    let mut q = to_str("\"") + path + to_str("\"")
    let qc = dg_find_col(&cx.src, line, &q)
    err_span(cx, line, to_str("0601"), msg, qc, len(&q), lab,
                to_str("use a path inside a permitted directory (paths with `..` are never allowed)"))
    let pi = perm_first_idx(cx, kind)
    if pi >= 0:
        let pl = cx.permlines[pi]
        let pc = dg_find_col(&cx.src, pl, &kn)
        let mut nt = to_str("permitted: ")
        let pt = cx.permpaths[pi]
        if pt >= 0:
            nt += to_str("\"") + text(&cx, pt) + to_str("\"")
        diag_note(cx, pl, pc, len(&kn), nt)

fn check_permits(cx: &mut Cx):
    let mut i = 0
    while i < len(&cx.nodes):
        let nd = cx.nodes[i]
        if nd.k == NK_CALL and nd.sidx >= 0:
            let nm = text(&cx, nd.sidx)
            let mut kind = -1
            if nm == "read_file":
                kind = 0
            elif nm == "write_file":
                kind = 1
            if kind >= 0:
                let a0 = nd.a
                let mut path = to_str("")
                let mut lnp = nd.line
                if a0 >= 0:
                    let an = cx.nodes[a0]
                    lnp = an.line
                    if an.k == NK_STRLIT:
                        path = text(&cx, an.sidx)
                if not perm_has(cx, kind):
                    emit_perm_kind(cx, nm, kind, nd.line)
                elif len(&path) > 0:
                    let pc2 = clone(&path)
                    if perm_covers(cx, kind, path, lnp) == 2:
                        emit_perm_path(cx, &pc2, kind, lnp)
        i += 1

fn perm_kind_name(kind: int) -> str:
    if kind == 1:
        return to_str("fs_write")
    if kind == 2:
        return to_str("ffi")
    return to_str("fs_read")

fn perm_first_idx(cx: &Cx, kind: int) -> int:
    let mut i = 0
    while i < len(&cx.permits):
        if cx.permits[i] == kind:
            return i
        i += 1
    return -1

fn perm_first_line(cx: &Cx, kind: int) -> int:
    let pi = perm_first_idx(cx, kind)
    if pi < 0:
        return -1
    return cx.permlines[pi]

fn check_struct_args(cx: &mut Cx, sidx: int, si: int, args: int, line: int):
    let fh = cx.structs[si].fields
    let want = chain_len(cx, fh)
    let got = chain_len(cx, args)
    if want != got:
        let raw = text(cx, sidx)
        let nm = base_name(&raw)
        let fw = plural(want, to_str(" field"), to_str(" fields"))
        let vw = plural(got, to_str(" value was"), to_str(" values were"))
        let mut msg = to_str("struct `") + clone(&nm) + to_str("` has ") + to_str(want) + fw
        msg += to_str(" but ") + to_str(got) + vw + to_str(" supplied")
        let tx = dg_line_text(&cx.src, line)
        let mut c0 = dg_find_col(&cx.src, line, &nm)
        let mut ln0 = len(&tx) - c0 + 1
        if c0 < 0:
            c0 = 1
            ln0 = 1
        err_span(cx, line, to_str("0103"), msg, c0, ln0, to_str("wrong number of fields"), to_str(""))
        return
    let mut a = args
    let mut f = fh
    let mut k = 1
    while a >= 0 and f >= 0:
        let at = type_of(cx, a)
        let fd = cx.nodes[f]
        if at != fd.a and at != TY_ERR and fd.a != TY_ERR:
            mismatch_arg(cx, a, line, fd.a, at)
        k += 1
        a = cx.nodes[a].nx
        f = fd.nx

fn type_genlit(cx: &mut Cx, n: int) -> int:
    let nd = cx.nodes[n]
    let gsi = gstruct_find(cx, nd.sidx)
    if gsi < 0:
        err_name(cx, nd.line, to_str("unknown struct `"), nd.sidx, to_str("`"))
        return TY_ERR
    let gd = cx.gstructs[gsi]
    let ntp = mo_nparams(cx, gd.tparams)
    let mut map = list[int]()
    let mut i = 0
    while i < ntp:
        push(&mut map, -1)
        i += 1
    let mut targs = -1
    if nd.b >= 0:
        targs = nd.b
        let given = targs_len(cx, targs)
        if given != ntp:
            let nm = text(&cx, nd.sidx)
            err(cx, nd.line, to_str("[0103] `") + nm + to_str("` takes ") + to_str(ntp)
                   + to_str(" type argument(s), but ") + to_str(given) + to_str(" were given"))
            return TY_ERR
    if targs < 0:
        let mut a = nd.a
        let mut f = gd.fields
        while a >= 0 and f >= 0:
            let at = type_of(cx, a)
            let ft = cx.nodes[f].a
            mo_unify(cx, ft, at, &mut map, nd.line)
            a = cx.nodes[a].nx
            f = cx.nodes[f].nx
        let nm_v = text(&cx, nd.sidx)
        targs = mo_targs_from_map(cx, &map, ntp, nd.line, nm_v, "struct")
        if targs < 0:
            return TY_ERR
    let mut head = -1
    let mut tail = -1
    let mut t = targs
    while t >= 0:
        let tn = cx.nodes[t].a
        let tln = cx.nodes[t].line
        let nt = mo_norm(cx, tn)
        let nn = mk(cx, NK_TARG, -1, nt, -1, -1, -1, tln)
        if head < 0:
            head = nn
        else:
            set_nx(cx, tail, nn)
        tail = nn
        t = cx.nodes[t].nx
    let gi = ginst_add(cx, nd.sidx, head, nd.line)
    let st = mo_mat(cx, gi_index(gi))
    mo_flush(cx)
    if st == TY_ERR:
        return TY_ERR
    if st == -1:
        return TY_ERR
    let si = struct_index(st)
    let sname = cx.structs[si].sidx
    cx.nodes[n].k = NK_STRUCTLIT
    cx.nodes[n].sidx = sname
    cx.nodes[n].b = -1
    return type_of(cx, n)

fn type_gcall(cx: &mut Cx, n: int, si: int, na: int, np: int) -> int:
    let nd = cx.nodes[n]
    let sym = cx.syms[si]
    if na != np:
        let nm = text(&cx, nd.sidx)
        err_arity(cx, nd.line, nm, np, na)
        return sym.ret
    let ntp = mo_nparams(cx, sym.tparams)
    let mut map = list[int]()
    let mut i = 0
    while i < ntp:
        push(&mut map, -1)
        i += 1
    let mut targs = -1
    if nd.b >= 0:
        targs = nd.b
        let given = targs_len(cx, targs)
        if given != ntp:
            let nm2 = text(&cx, nd.sidx)
            err(cx, nd.line, to_str("[0103] `") + nm2 + to_str("` takes ") + to_str(ntp)
                   + to_str(" type argument(s), but ") + to_str(given) + to_str(" were given"))
            return TY_ERR
    if targs < 0:
        let mut a = nd.a
        let mut p = sym.params
        while a >= 0 and p >= 0:
            let at = type_of(cx, a)
            let pt = cx.nodes[p].a
            mo_unify(cx, pt, at, &mut map, nd.line)
            a = cx.nodes[a].nx
            p = cx.nodes[p].nx
        let et2 = cx.expect_ty
        if et2 != TY_ERR and et2 != TY_VOID:
            mo_unify(cx, sym.ret, et2, &mut map, nd.line)
        let nm_c = text(&cx, nd.sidx)
        targs = mo_targs_from_map(cx, &map, ntp, nd.line, nm_c, "function")
        if targs < 0:
            return TY_ERR
    let mut head = -1
    let mut tail = -1
    let mut t = targs
    while t >= 0:
        let tn = cx.nodes[t].a
        let tln = cx.nodes[t].line
        let nt = mo_norm(cx, tn)
        let nn = mk(cx, NK_TARG, -1, nt, -1, -1, -1, tln)
        if head < 0:
            head = nn
        else:
            set_nx(cx, tail, nn)
        tail = nn
        t = cx.nodes[t].nx
    check_bounds(cx, sym.tparams, head, nd.line, text(cx, nd.sidx))
    let name = mo_inst(cx, nd.sidx, head, nd.line)
    cx.nodes[n].sidx = name
    cx.nodes[n].b = -1
    register_one_inst(cx, name)
    let mut rt = sym.ret
    if rt != 0:
        rt = mo_norm(cx, mo_sub(cx, rt, head))
    mo_flush(cx)
    return rt


fn check_bounds(cx: &mut Cx, tparams: int, targs: int, line: int, fname: str):
    let mut tp = tparams
    let mut pos = 0
    while tp >= 0:
        let mut b = cx.nodes[tp].a
        while b >= 0:
            let trn = cx.nodes[b].sidx
            let at = targ_at(cx, targs, pos)
            if tdecl_find(cx, trn) < 0:
                let tn = text(&cx, trn)
                err_code(cx, line, to_str("0104"),
                            to_str("`") + tn + to_str("` is not a trait"))
            elif at != TY_ERR:
                let bt = deref_ty(at)
                let mut ok = 0
                if is_struct(bt):
                    let si = struct_index(bt)
                    if si < len(&cx.structs):
                        let sn = cx.structs[si].sidx
                        if impl_find(cx, trn, sn) >= 0:
                            ok = 1
                if ok == 0:
                    let tn2 = text(&cx, trn)
                    let an = ty_name(&cx, at)
                    let mut msg = to_str("`") + clone(&an) + to_str("` does not implement `")
                    msg += clone(&tn2) + to_str("`, which `") + clone(&fname) + to_str("` requires")
                    let mut lab = to_str("type argument ") + to_str(pos + 1) + to_str(" of `")
                    lab += clone(&fname) + to_str("` is bound to `") + clone(&tn2) + to_str("`")
                    let mut h = to_str("write `impl ") + clone(&tn2) + to_str(" for ") + clone(&an)
                    h += to_str(":` with the methods the trait declares")
                    err_needle_call(cx, line, to_str("0104"), msg, &fname, lab, h)
                    let bline = cx.nodes[b].line
                    let bcol = dg_name_col(&cx.src, bline, &fname)
                    let mut nt3 = to_str("bound declared here")
                    diag_note(cx, bline, bcol, len(&fname), nt3)
            b = cx.nodes[b].nx
        pos += 1
        tp = cx.nodes[tp].nx

fn self_subst(cx: &Cx, t: int, si: int) -> int:
    if si < 0:
        return t
    let st = TY_STRUCT_BASE + si
    if t == st:
        return TY_SELF
    if is_mref(t):
        return mkref(self_subst(cx, ref_inner(t), si), 1)
    if is_ref(t):
        return mkref(self_subst(cx, ref_inner(t), si), 0)
    if is_list(t):
        return mklst(self_subst(cx, list_elem(t), si))
    return t

fn sig_same(cx: &Cx, a: int, b: int, si: int) -> bool:
    return self_subst(cx, a, si) == self_subst(cx, b, si)

fn trait_check(cx: &mut Cx):
    let mut i = 0
    while i < len(&cx.idefs):
        let d = cx.idefs[i]
        let ti = tdecl_find(cx, d.tra)
        let si = struct_find(cx, d.stru)
        let tnm = text(&cx, d.tra)
        let snm = text(&cx, d.stru)
        if ti < 0:
            let c0 = dg_kw_col(&cx.src, d.line, "impl ")
            let mut mt = to_str("cannot find trait `") + clone(&tnm) + to_str("`")
            let mut ht = to_str("declare it with `trait ") + clone(&tnm) + to_str(":` before implementing it")
            err_span(cx, d.line, to_str("0104"), mt, c0, len(&tnm), to_str("unknown trait"), ht)
            cx.idefs[i].stru = -2
            let mut mi = 0
            while mi < len(&cx.imethods):
                if cx.imethods[mi].imp == i:
                    let fnn = cx.nodes[cx.imethods[mi].fnode].sidx
                    let msi = find_sym(cx, fnn)
                    if msi >= 0:
                        cx.syms[msi].params = -1
                mi += 1
        elif si < 0:
            if gstruct_find(cx, d.stru) < 0:
                err_code(cx, d.line, to_str("0104"),
                            to_str("no struct `") + snm + to_str("` to implement for"))
        else:
            let dup = impl_find(cx, d.tra, d.stru)
            if dup >= 0:
                if cx.idefs[dup].line != d.line:
                    let c0 = dg_kw_col(&cx.src, d.line, "impl ")
                    let mut m0 = to_str("`") + clone(&snm) + to_str("` already implements `") + clone(&tnm) + to_str("`")
                    err_span(cx, d.line, to_str("0104"), m0, c0, len(&tnm),
                                to_str("second implementation"), to_str(""))
                    let fdl = cx.idefs[dup].line
                    let fc0 = dg_kw_col(&cx.src, fdl, "impl ")
                    let mut nt0 = to_str("first implemented here")
                    diag_note(cx, fdl, fc0, len(&tnm), nt0)
            let mut m = cx.tdecls[ti].methods
            while m >= 0:
                let mn = cx.nodes[m].sidx
                let im = imethod_find(cx, d.stru, mn)
                if im == -1:
                    let mnm = text(&cx, mn)
                    let mlab = to_str("add `fn ") + clone(&mnm) + to_str("(...)` to the impl block")
                    err_needle(cx, d.line, to_str("0104"),
                                  to_str("`impl ") + clone(&tnm) + to_str(" for ") + clone(&snm)
                                  + to_str("` does not provide `") + clone(&mnm) + to_str("`"),
                                  &tnm, to_str("missing method"), mlab)
                    let mline = cx.nodes[m].line
                    let mcol = dg_name_col(&cx.src, mline, &mnm)
                    let mut nt = to_str("declared here")
                    diag_note(cx, mline, mcol, len(&mnm), nt)
                elif im >= 0:
                    let fnode = cx.imethods[im].fnode
                    let fnd = cx.nodes[fnode]
                    let mut bad = false
                    let mret = cx.nodes[m].b
                    if not sig_same(cx, fnd.a, mret, si):
                        let want = ty_name(&cx, mret)
                        let got = ty_name(&cx, fnd.a)
                        let mnm2 = text(&cx, mn)
                        let imline = cx.imethods[im].line
                        err_needle(cx, imline, to_str("0104"),
                                      to_str("`") + clone(&mnm2) + to_str("` returns `") + got
                                      + to_str("`, but `") + clone(&tnm) + to_str("` declares `")
                                      + want + to_str("`"),
                                      &mnm2, to_str("different return type"), to_str(""))
                        let mline2 = cx.nodes[m].line
                        let mcol2 = dg_name_col(&cx.src, mline2, &mnm2)
                        let mut nt2 = to_str("declared here")
                        diag_note(cx, mline2, mcol2, len(&mnm2), nt2)
                        bad = true
                    let mut p1 = fnd.b
                    let mp0 = cx.nodes[m].a
                    let mut p2 = mp0
                    let mut k = 1
                    while p1 >= 0 and p2 >= 0:
                        let t1 = cx.nodes[p1].a
                        let t2 = cx.nodes[p2].a
                        if not sig_same(cx, t1, t2, si):
                            if not bad:
                                let mnm3 = text(&cx, mn)
                                let w2 = ty_name(&cx, t2)
                                let g2 = ty_name(&cx, t1)
                                let imline2 = cx.imethods[im].line
                                err_code(cx, imline2, to_str("0104"),
                                            to_str("parameter ") + to_str(k) + to_str(" of `")
                                            + mnm3 + to_str("` is `") + g2
                                            + to_str("`, but `") + tnm + to_str("` declares `")
                                            + w2 + to_str("`"))
                            bad = true
                        p1 = cx.nodes[p1].nx
                        p2 = cx.nodes[p2].nx
                    if (p1 >= 0) or (p2 >= 0):
                        if not bad:
                            let mnm4 = text(&cx, mn)
                            let imline3 = cx.imethods[im].line
                            err_code(cx, imline3, to_str("0104"),
                                        to_str("`") + mnm4 + to_str("` has the wrong number of parameters"))
                m = cx.nodes[m].nx
            let mut q = 0
            while q < len(&cx.imethods):
                let im = cx.imethods[q]
                if im.imp == i:
                    if trait_method(cx, ti, im.sidx) < 0:
                        let mnm5 = text(&cx, im.sidx)
                        let h5 = to_str("remove it, or declare it in `trait ") + clone(&tnm) + to_str(":`")
                        err_needle(cx, im.line, to_str("0104"),
                                      to_str("`") + clone(&tnm) + to_str("` has no method `")
                                      + clone(&mnm5) + to_str("`"),
                                      &mnm5, to_str("not declared by the trait"), h5)
                q += 1
        i += 1

fn recv_struct(cx: &Cx, rt: int) -> int:
    let bt = deref_ty(rt)
    if not is_struct(bt):
        return -1
    return struct_index(bt)

fn mcall_rewrite(cx: &mut Cx, n: int, bname: &str):
    let nd = cx.nodes[n]
    let bn2 = clone(bname)
    let bidx = add_str(cx, bn2)
    let recv = nd.a
    set_nx(cx, recv, nd.b)
    cx.nodes[n].k = NK_CALL
    cx.nodes[n].sidx = bidx
    cx.nodes[n].a = recv
    cx.nodes[n].b = -1

fn type_mcall(cx: &mut Cx, n: int) -> int:
    let nd = cx.nodes[n]
    let mname = nd.sidx
    let rt = type_of(cx, nd.a)
    if rt == TY_ERR:
        return TY_ERR
    let bt0 = deref_ty(rt)
    let mtx = text(&cx, mname)
    if mtx == to_str("len"):
        if bt0 == TY_STR:
            mcall_rewrite(cx, n, "len")
            return TY_INT
        if is_list(bt0) or is_arr(bt0):
            mcall_rewrite(cx, n, "len")
            return TY_INT
    if bt0 == TY_STR and mtx == to_str("char_at"):
        mcall_rewrite(cx, n, "char_at")
        return TY_INT
    if bt0 == TY_STR and mtx == to_str("substr"):
        mcall_rewrite(cx, n, "substr")
        return TY_STR
    if is_list(bt0) or bt0 == TY_STR:
        if mtx == to_str("push") or mtx == to_str("pop") or mtx == to_str("clear"):
            if is_list(bt0):
                let recv0 = nd.a
                let ad = mk(cx, NK_ADDR, -1, recv0, 1, -1, 1, nd.line)
                set_nx(cx, ad, nd.b)
                let bidx2 = add_str(cx, clone(&mtx))
                cx.nodes[n].k = NK_CALL
                cx.nodes[n].sidx = bidx2
                cx.nodes[n].a = ad
                cx.nodes[n].b = -1
                return builtin_ret(cx, n)
    let si = recv_struct(cx, rt)
    let mut target = -1
    let mut want_mut = 0
    let mut byval = 0
    let mut psi = find_sym(cx, mname)
    if psi < 0 and si >= 0:
        let snt = text(&cx, cx.structs[si].sidx)
        let mut dot = -1
        let mut di = 0
        while di < len(&snt):
            if char_at(&snt, di) == 46:
                dot = di
            di += 1
        if dot >= 0:
            let pfx2 = substr(&snt, 0, dot + 1)
            let mnt = text(&cx, mname)
            let q4 = add_str(cx, pfx2 + mnt)
            psi = find_sym(cx, q4)
    if psi >= 0:
        let psym = cx.syms[psi]
        if psym.params >= 0:
            let pt = cx.nodes[psym.params].a
            let pd = deref_ty(pt)
            if si >= 0 and is_struct(pd) and struct_index(pd) == si:
                target = psi
                if not is_ref(pt):
                    byval = 1
                elif is_mref(pt):
                    want_mut = 1
    if target < 0 and si >= 0:
        let sname0 = cx.structs[si].sidx
        let im = imethod_find(cx, sname0, mname)
        if im == -2:
            let mnm = text(&cx, mname)
            let snm = text(&cx, cx.structs[si].sidx)
            let rn1 = cx.nodes[nd.a]
            let mut nd3 = clone(&mnm)
            if rn1.k == NK_NAME:
                let rtx = text(&cx, rn1.sidx)
                nd3 = rtx + to_str(".") + clone(&mnm)
            let mut c1 = dg_find_col(&cx.src, nd.line, &nd3)
            let mut l1 = len(&nd3)
            if c1 < 0:
                c1 = dg_last_col(&cx.src, nd.line, &mnm)
                l1 = len(&mnm)
            let mut m1 = to_str("more than one trait gives `") + clone(&snm) + to_str("` a method `") + clone(&mnm) + to_str("`")
            err_span(cx, nd.line, to_str("0104"), m1, c1, l1, to_str("ambiguous method"),
                        to_str("rename one of the methods, or call the function that implements it directly"))
            let mut q1 = 0
            while q1 < len(&cx.imethods):
                let im1 = cx.imethods[q1]
                if im1.sidx == mname and im1.imp < len(&cx.idefs):
                    if cx.idefs[im1.imp].stru == sname0:
                        let il = cx.idefs[im1.imp].line
                        let ic = dg_kw_col(&cx.src, il, "impl ")
                        let tname = text(&cx, cx.idefs[im1.imp].tra)
                        let mut nt1 = to_str("in trait `") + clone(&tname) + to_str("`")
                        diag_note(cx, il, ic, len(&tname), nt1)
                q1 += 1
            return TY_ERR
        if im >= 0:
            let fnode = cx.imethods[im].fnode
            let fnn = cx.nodes[fnode].sidx
            target = find_sym(cx, fnn)
            if target < 0:
                let fnd2 = cx.nodes[fnode]
                let sy = Sym(fnd2.sidx, fnd2.a, fnd2.b, fnd2.line, fnd2.d, -1)
                push(&mut cx.syms, sy)
                target = len(&cx.syms) - 1
            let fpt = cx.nodes[cx.syms[target].params].a
            if is_mref(fpt):
                want_mut = 1
    if target < 0:
        let mnm2 = text(&cx, mname)
        let tnm = want_ty_name(&cx, rt)
        let mnm7 = text(&cx, mname)
        let mut c0 = dg_last_col(&cx.src, nd.line, &mnm7)
        let mut ln = len(&mnm7)
        let nend = c0 - 1 + len(&mnm7)
        if c0 >= 0:
            let ltx = dg_line_text(&cx.src, nd.line)
            let mut st7 = c0 - 1
            let mut go7 = true
            while go7 and st7 > 0:
                let ch = char_at(&ltx, st7 - 1)
                let isid = (ch >= 97 and ch <= 122) or (ch >= 65 and ch <= 90) or (ch >= 48 and ch <= 57)
                if isid or ch == 95 or ch == 46 or ch == 93 or ch == 41 or ch == 91 or ch == 34:
                    st7 -= 1
                else:
                    go7 = false
            c0 = st7 + 1
            ln = nend - st7
        let mut hl = to_str("")
        if si >= 0:
            let sname7 = cx.structs[si].sidx
            let mut hint = list[int]()
            trait_impl_hint(cx, mname, sname7, &mut hint)
            if len(&hint) >= 2:
                let tr7 = text(&cx, hint[0])
                let st7n = text(&cx, hint[1])
                let cs7 = text(&cx, sname7)
                hl = to_str("`") + st7n + to_str("` gets `") + clone(&mnm7) + to_str("` from trait `")
                hl += tr7 + to_str("`; write `impl ") + text(&cx, hint[0]) + to_str(" for ") + cs7 + to_str(":`")
        let mut msg = to_str("no function or method `") + clone(&mnm2) + to_str("` found for type `") + tnm + to_str("`")
        err_span(cx, nd.line, to_str("0102"), msg, c0, ln, to_str("unknown method"), hl)
        return TY_ERR
    let sym = cx.syms[target]
    let ret = sym.ret
    let callee = sym.sidx
    let np = chain_len(cx, sym.params)
    let na = chain_len(cx, nd.b)
    if na + 1 != np:
        let mnm3 = text(&cx, mname)
        err_arity(cx, nd.line, mnm3, np - 1, na)
        return ret
    let mut recv = -1
    if byval == 1:
        recv = nd.a
    else:
        if is_ref(rt):
            if want_mut == 1 and not is_mref(rt):
                let mnm4 = text(&cx, mname)
                err_code(cx, nd.line, to_str("0301"),
                            to_str("`") + mnm4 + to_str("` needs a `&mut Self` receiver"))
                return ret
            recv = nd.a
        else:
            recv = mk(cx, NK_ADDR, -1, nd.a, want_mut, -1, -1, nd.line)
    set_nx(cx, recv, nd.b)
    push(&mut cx.syms, Sym(callee, ret, sym.params, sym.line, sym.modpfx, -1))
    cx.nodes[n].k = NK_CALL
    cx.nodes[n].sidx = callee
    cx.nodes[n].a = recv
    cx.nodes[n].b = -1
    return ret

fn type_call(cx: &mut Cx, n: int) -> int:
    let nd = cx.nodes[n]
    if is_builtin(cx, n):
        return builtin_ret(cx, n)
    let si = resolve_sym(cx, nd.sidx)
    if si < 0:
        let fname = text(&cx, nd.sidx)
        let vv = find_var(cx, nd.sidx)
        let gg = global_find(cx, nd.sidx)
        if vv >= 0 or gg >= 0:
            let c0 = dg_last_col(&cx.src, nd.line, &fname)
            let mut mv = to_str("`") + clone(&fname) + to_str("` is a variable, not a function")
            err_span(cx, nd.line, to_str("0101"), mv, c0, len(&fname),
                        to_str("cannot call a value"), to_str(""))
            return TY_ERR
        let mut fh2 = suggest_help(&cx, &fname, 2)
        if len(&fh2) == 0:
            fh2 = to_str("check the spelling, or declare/import the function before calling it")
        let mut msgf = to_str("cannot find function `") + clone(&fname) + to_str("` in this scope")
        let c0f = dg_last_col(&cx.src, nd.line, &fname)
        err_span(cx, nd.line, to_str("0102"), msgf, c0f, len(&fname), to_str("not found"), fh2)
        return TY_ERR
    let sym = cx.syms[si]
    let na = chain_len(cx, nd.a)
    let np = chain_len(cx, sym.params)
    if sym.tparams >= 0:
        return type_gcall(cx, n, si, na, np)
    if nd.b >= 0:
        let nm0 = text(&cx, nd.sidx)
        err(cx, nd.line, to_str("[0101] `") + nm0
               + to_str("` does not take type arguments"))
        return TY_ERR
    if na != np:
        let nm = text(&cx, nd.sidx)
        err_arity(cx, nd.line, nm, np, na)
        return sym.ret
    let mut a = nd.a
    let mut p = sym.params
    let mut k = 1
    while a >= 0 and p >= 0:
        let at = type_of(cx, a)
        let pn = cx.nodes[p]
        if not arg_ok(at, pn.a) and at != TY_ERR and pn.a != TY_ERR:
            mismatch_arg(cx, a, nd.line, pn.a, at)
        k += 1
        a = cx.nodes[a].nx
        p = pn.nx
    return sym.ret

fn emit_int(cx: &mut Cx, v: int):
    if v == -9223372036854775807 - 1:
        cx.out += "(-9223372036854775807LL - 1)"
    else:
        let t = to_str(v)
        cx.out += &t

fn emit_name(cx: &mut Cx, idx: int):
    let t = text(cx, idx)
    cx.out += &t

fn emit_float_lit(cx: &mut Cx, idx: int):
    let t = text(cx, idx)
    cx.out += &t

fn c_escape(cx: &mut Cx, s: &str):
    let n = len(s)
    let mut i = 0
    while i < n:
        let c = char_at(s, i)
        if c == 92:
            cx.out += "\\\\"
        elif c == 34:
            cx.out += "\\\""
        elif c == 10:
            cx.out += "\\n"
        elif c == 9:
            cx.out += "\\t"
        elif c == 13:
            cx.out += "\\r"
        elif c < 32 or c > 126:
            let hi = c / 64
            let mid = (c - hi * 64) / 8
            let lo = c - hi * 64 - mid * 8
            cx.out += "\\"
            emit_int(cx, hi)
            emit_int(cx, mid)
            emit_int(cx, lo)
        else:
            cx.out += substr(s, i, i + 1)
        i += 1

fn emit_str_lit(cx: &mut Cx, idx: int):
    let t = text(cx, idx)
    let n = len(&t)
    cx.out += "fs_lit(\""
    c_escape(cx, &t)
    cx.out += "\", "
    emit_int(cx, n)
    cx.out += ")"

fn indent(cx: &mut Cx, depth: int):
    let mut i = 0
    while i < depth:
        cx.out += "    "
        i += 1

fn emit_bin(cx: &mut Cx, n: int):
    let nd = cx.nodes[n]
    let op = nd.a
    let l = type_of(cx, nd.b)
    if op == OP_AND or op == OP_OR:
        cx.out += "("
        emit_expr(cx, nd.b)
        if op == OP_AND:
            cx.out += " && "
        else:
            cx.out += " || "
        emit_expr(cx, nd.c)
        cx.out += ")"
        return
    if is_cmp(op):
        emit_cmp(cx, n, deref_ty(l))
        return
    if op == OP_PLUS and deref_ty(l) == TY_STR:
        cx.out += "fs_concat("
        emit_expr(cx, nd.b)
        cx.out += ", "
        emit_expr(cx, nd.c)
        cx.out += ")"
        return
    if l == TY_INT:
        let fnm = iname(op)
        cx.out += &fnm
        cx.out += "("
        emit_expr(cx, nd.b)
        cx.out += ", "
        emit_expr(cx, nd.c)
        cx.out += ")"
        return
    let on = op_name(op)
    cx.out += "("
    emit_expr(cx, nd.b)
    cx.out += &on
    emit_expr(cx, nd.c)
    cx.out += ")"

fn emit_cmp(cx: &mut Cx, n: int, l: int):
    let nd = cx.nodes[n]
    let op = nd.a
    if l == TY_STR:
        if op == OP_EQ or op == OP_NE:
            if op == OP_NE:
                cx.out += "(!"
            cx.out += "fs_eq("
            emit_expr(cx, nd.b)
            cx.out += ", "
            emit_expr(cx, nd.c)
            cx.out += ")"
            if op == OP_NE:
                cx.out += ")"
            return
        let on = op_name(op)
        cx.out += "(fs_cmp("
        emit_expr(cx, nd.b)
        cx.out += ", "
        emit_expr(cx, nd.c)
        cx.out += ") "
        cx.out += &on
        cx.out += " 0)"
        return
    let on = op_name(op)
    cx.out += "("
    emit_expr(cx, nd.b)
    cx.out += " "
    cx.out += &on
    cx.out += " "
    emit_expr(cx, nd.c)
    cx.out += ")"

fn emit_un(cx: &mut Cx, n: int):
    let nd = cx.nodes[n]
    if nd.a == OP_NOT:
        cx.out += "(!"
        emit_expr(cx, nd.b)
        cx.out += ")"
        return
    let t = type_of(cx, nd.b)
    if t == TY_INT:
        cx.out += "fi_neg("
        emit_expr(cx, nd.b)
        cx.out += ")"
        return
    cx.out += "(-"
    emit_expr(cx, nd.b)
    cx.out += ")"

fn emit_ref_arg(cx: &mut Cx, n: int):
    if n < 0:
        return
    let ad = cx.nodes[n]
    if ad.k == NK_ADDR:
        let ity = type_of(cx, ad.a)
        if is_ref(ity):
            emit_expr(cx, ad.a)
            return
        cx.out += "&("
        emit_expr(cx, ad.a)
        cx.out += ")"
        return
    emit_expr(cx, n)

fn emit_arglist(cx: &mut Cx, head: int):
    let mut a = head
    let mut first = 1
    while a >= 0:
        if first == 0:
            cx.out += ", "
        first = 0
        emit_expr(cx, a)
        a = cx.nodes[a].nx

fn emit_print(cx: &mut Cx, head: int):
    cx.out += "("
    let mut a = head
    let mut first = 1
    while a >= 0:
        if first == 0:
            cx.out += ", fs_sp(), "
        first = 0
        let t = deref_ty(type_of(cx, a))
        if t == TY_INT:
            cx.out += "fs_puti("
        elif t == TY_BOOL:
            cx.out += "fs_putb("
        elif t == TY_FLOAT:
            cx.out += "fs_putf("
        elif t == TY_STR:
            cx.out += "fs_puts("
        else:
            cx.out += "fs_puti((int64_t)0 * 0 + (int64_t)"
        emit_expr(cx, a)
        cx.out += ")"
        a = cx.nodes[a].nx
    if first == 1:
        cx.out += "fs_nl()"
    else:
        cx.out += ", fs_nl()"
    cx.out += ")"

fn emit_builtin(cx: &mut Cx, n: int):
    let nd = cx.nodes[n]
    let nm = text(&cx, nd.sidx)
    if nm == "print":
        emit_print(cx, nd.a)
        return
    if nm == "assert":
        cx.out += "fs_assert("
        emit_expr(cx, nd.a)
        cx.out += ")"
        return
    if nm == "to_str":
        let t = arg_ty(cx, nd.a, 0)
        if t == TY_INT:
            cx.out += "fs_i2s("
        elif t == TY_BOOL:
            cx.out += "fs_b2s("
        elif t == TY_FLOAT:
            cx.out += "fs_f2s("
        else:
            cx.out += "fs_dup("
        emit_expr(cx, nd.a)
        cx.out += ")"
        return
    if nm == "to_float":
        cx.out += "((double)"
        emit_expr(cx, nd.a)
        cx.out += ")"
        return
    if nm == "sqrt" or nm == "fabs":
        if nm == "sqrt":
            cx.out += "fs_sqrt("
        else:
            cx.out += "fs_fabs("
        emit_expr(cx, nd.a)
        cx.out += ")"
        return
    if nm == "wrap_add" or nm == "wrap_sub" or nm == "wrap_mul":
        if nm == "wrap_add":
            cx.out += "fi_wadd("
        elif nm == "wrap_sub":
            cx.out += "fi_wsub("
        else:
            cx.out += "fi_wmul("
        emit_arglist(cx, nd.a)
        cx.out += ")"
        return
    if nm == "sleep":
        cx.out += "fs_sleep("
        emit_expr(cx, nd.a)
        cx.out += ")"
        return
    if nm == "abs":
        let t = arg_ty(cx, nd.a, 0)
        if t == TY_FLOAT:
            cx.out += "fs_fabs("
        else:
            cx.out += "fi_abs("
        emit_expr(cx, nd.a)
        cx.out += ")"
        return
    if nm == "min" or nm == "max":
        let t = arg_ty(cx, nd.a, 0)
        if t == TY_FLOAT:
            if nm == "min":
                cx.out += "fs_fmin("
            else:
                cx.out += "fs_fmax("
        else:
            if nm == "min":
                cx.out += "fi_min("
            else:
                cx.out += "fi_max("
        emit_arglist(cx, nd.a)
        cx.out += ")"
        return
    if nm == "push" or nm == "pop":
        let a0 = nd.a
        let lt = deref_ty(arg_ty(cx, a0, 0))
        let el = list_elem(lt)
        let tag = ty_tag(&cx, el)
        if nm == "push":
            cx.out += "cfl_"
        else:
            cx.out += "cfl_"
        cx.out += &tag
        if nm == "push":
            cx.out += "_push("
        else:
            cx.out += "_pop("
        emit_ref_arg(cx, a0)
        if nm == "push":
            let a1 = cx.nodes[a0].nx
            if a1 >= 0:
                cx.out += ", "
                emit_expr(cx, a1)
        cx.out += ")"
        return
    if nm == "clear":
        let a0c = nd.a
        let lt3 = deref_ty(arg_ty(cx, a0c, 0))
        let el3 = list_elem(lt3)
        let tag3 = ty_tag(&cx, el3)
        cx.out += "(("
        emit_ref_arg(cx, a0c)
        cx.out += ")->n = 0)"
        return
    if nm == "clone":
        let a0b = nd.a
        let inner = deref_ty(arg_ty(cx, a0b, 0))
        let ad = cx.nodes[a0b]
        if inner == TY_STR:
            cx.out += "fs_dup("
            emit_expr(cx, a0b)
            cx.out += ")"
        elif ad.k == NK_ADDR:
            emit_expr(cx, ad.a)
        else:
            emit_expr(cx, a0b)
        return
    if nm == "read_file":
        cx.out += "fs_read_file("
        emit_arglist(cx, nd.a)
        cx.out += ")"
        return
    if nm == "write_file":
        cx.out += "fs_write_file("
        emit_arglist(cx, nd.a)
        cx.out += ")"
        return
    if nm == "len":
        let at = arg_ty(cx, nd.a, 0)
        let dt = deref_ty(at)
        if is_arr(dt):
            if is_ref(at):
                cx.out += "(*("
                emit_expr(cx, nd.a)
                cx.out += "))"
            else:
                cx.out += "("
                emit_expr(cx, nd.a)
                cx.out += ")"
            cx.out += ".n"
            return
        if is_list(dt):
            if is_ref(at):
                cx.out += "(*("
                emit_expr(cx, nd.a)
                cx.out += "))"
            else:
                cx.out += "("
                emit_expr(cx, nd.a)
                cx.out += ")"
            cx.out += ".n"
            return
        cx.out += "fs_len("
        emit_expr(cx, nd.a)
        cx.out += ")"
        return
    if nm == "to_int":
        cx.out += "fi_ftoi("
        emit_expr(cx, nd.a)
        cx.out += ")"
        return
    if nm == "substr":
        cx.out += "fs_substr("
        emit_arglist(cx, nd.a)
        cx.out += ")"
        return
    if nm == "char_at":
        cx.out += "fs_char_at("
        emit_arglist(cx, nd.a)
        cx.out += ")"
        return

fn emit_call(cx: &mut Cx, n: int):
    let nd = cx.nodes[n]
    if is_builtin(cx, n):
        emit_builtin(cx, n)
        return
    let si2 = resolve_sym(cx, nd.sidx)
    let mut realnm = nd.sidx
    if si2 >= 0:
        realnm = cx.syms[si2].sidx
    cx.out += "f_"
    let cfname = cname(&cx, realnm)
    cx.out += &cfname
    cx.out += "("
    emit_arglist(cx, nd.a)
    cx.out += ")"

fn emit_expr(cx: &mut Cx, n: int):
    if n < 0:
        return
    let nd = cx.nodes[n]
    if nd.k == NK_INTLIT:
        emit_int(cx, nd.a)
        return
    if nd.k == NK_FLOATLIT:
        emit_float_lit(cx, nd.sidx)
        return
    if nd.k == NK_STRLIT:
        emit_str_lit(cx, nd.sidx)
        return
    if nd.k == NK_BOOL:
        if nd.a == 1:
            cx.out += "true"
        else:
            cx.out += "false"
        return
    if nd.k == NK_NAME:
        if find_var(cx, nd.sidx) < 0 and global_find(cx, nd.sidx) >= 0:
            cx.out += "g_"
            emit_name(cx, nd.sidx)
            return
        let ci = resolve_const(cx, nd.sidx)
        if ci >= 0 and find_var(cx, nd.sidx) < 0:
            let cv = cx.consts[ci].val
            emit_int(cx, cv)
            return
        cx.out += "v_"
        emit_name(cx, nd.sidx)
        return
    if nd.k == NK_FIELD:
        let bt = type_of(cx, nd.a)
        emit_expr(cx, nd.a)
        if is_ref(bt):
            cx.out += "->"
        else:
            cx.out += "."
        emit_name(cx, nd.sidx)
        return
    if nd.k == NK_ARRLIT:
        let at2 = type_of(cx, n)
        let tag2 = ty_tag(&cx, at2)
        cx.out += "(cfa_"
        cx.out += &tag2
        cx.out += "){{"
        let mut a4 = nd.a
        let mut first2 = 1
        let mut reps = 1
        if cx.nodes[a4].nx < 0:
            reps = nd.d
            if reps > 4096:
                reps = 1
        while a4 >= 0:
            if first2 == 0:
                cx.out += ", "
            first2 = 0
            let mut r = 0
            while r < reps:
                if r > 0:
                    cx.out += ", "
                emit_expr(cx, a4)
                r += 1
            if reps > 1:
                a4 = -1
            else:
                a4 = cx.nodes[a4].nx
        let cnts = to_str(nd.d)
        cx.out += "}, "
        cx.out += &cnts
        cx.out += "}"
        return
    if nd.k == NK_INDEX:
        let bt2 = type_of(cx, nd.a)
        cx.out += "FS_IDX("
        if is_ref(bt2):
            cx.out += "*("
            emit_expr(cx, nd.a)
            cx.out += ")"
        else:
            emit_expr(cx, nd.a)
        cx.out += ", "
        emit_expr(cx, nd.b)
        cx.out += ")"
        return
    if nd.k == NK_ADDR:
        let inner = type_of(cx, nd.a)
        if inner == TY_STR or is_ref(inner):
            emit_expr(cx, nd.a)
            return
        cx.out += "&("
        emit_expr(cx, nd.a)
        cx.out += ")"
        return
    if nd.k == NK_LISTLIT:
        let lt = mklst(nd.a)
        let ltc = cty(&cx, lt)
        cx.out += "("
        cx.out += &ltc
        cx.out += "){ NULL, 0, 0 }"
        return
    if nd.k == NK_STRUCTLIT:
        let st = TY_STRUCT_BASE + struct_find(cx, nd.sidx)
        let stc = cty(&cx, st)
        cx.out += "("
        cx.out += &stc
        cx.out += "){ "
        emit_arglist(cx, nd.a)
        cx.out += " }"
        return
    if nd.k == NK_BIN:
        emit_bin(cx, n)
        return
    if nd.k == NK_UN:
        emit_un(cx, n)
        return
    if nd.k == NK_MCALL:
        type_mcall(cx, n)
        if cx.nodes[n].k == NK_CALL:
            emit_expr(cx, n)
        else:
            cx.out += "0"
        return
    if nd.k == NK_DEREF:
        let dt = type_of(cx, nd.a)
        if ref_inner(dt) == TY_STR:
            emit_expr(cx, nd.a)
            return
        cx.out += "(*"
        emit_expr(cx, nd.a)
        cx.out += ")"
        return
    if nd.k == NK_CALL:
        emit_call(cx, n)
        return
    cx.out += "0"

fn check_cond(cx: &mut Cx, n: int, what: str, line: int):
    let t = type_of(cx, n)
    if t != TY_BOOL and t != TY_ERR:
        let gotn = ty_show(cx, n, t)
        let ndl = arg_needle(cx, n)
        err_mismatch_needle(cx, line, to_str("bool"), gotn, &ndl, 5)

fn emit_let(cx: &mut Cx, n: int, depth: int):
    let nd = cx.nodes[n]
    let mut ty = nd.a
    cx.expect_ty = ty
    let mut et = TY_ERR
    if nd.b >= 0:
        et = type_of(cx, nd.b)
    cx.expect_ty = TY_ERR
    if ty == 0 or ty == TY_ERR:
        ty = et
    elif et != TY_ERR and ty != et:
        let dn = ty_name(&cx, ty)
        let encl = nd.c
        let en2 = ty_show(cx, encl, et)
        let mut hk = 0
        if is_ref(et) and ref_inner(et) == ty:
            hk = 2
        elif ty == TY_INT and et == TY_FLOAT:
            hk = 4
        elif ty == TY_FLOAT and et == TY_INT:
            hk = 3
        err_mismatch(cx, nd.line, dn, en2, 2, hk)
    indent(cx, depth)
    let ct = cty(&cx, ty)
    cx.out += &ct
    cx.out += " v_"
    emit_name(cx, nd.sidx)
    if nd.b >= 0:
        cx.out += " = "
        emit_expr(cx, nd.b)
    cx.out += ";\n"
    declare(cx, nd.sidx, ty, nd.c)
    declare_mark_uninit(cx, nd.sidx, nd.d)
    if ty == TY_INT and nd.b >= 0:
        if ce_has(cx, nd.b) == 1:
            let vi9 = find_var(cx, nd.sidx)
            if vi9 >= 0:
                cx.vars[vi9].chas = 1
                cx.vars[vi9].cval = ce_val(cx, nd.b)

fn declare_mark_uninit(cx: &mut Cx, sidx: int, d: int):
    if d != 1:
        return
    let vi = find_var(cx, sidx)
    if vi >= 0:
        cx.vars[vi].dunin = 1

fn place_mut(cx: &mut Cx, n: int) -> bool:
    let nd = cx.nodes[n]
    if nd.k == NK_NAME:
        let vi = find_var(cx, nd.sidx)
        if vi < 0:
            let gi = global_find(cx, nd.sidx)
            if gi >= 0:
                return cx.globals[gi].ismut == 1
            return false
        return cx.vars[vi].ismut == 1
    if nd.k == NK_DEREF:
        let dt = type_of(cx, nd.a)
        return is_mref(dt)
    if nd.k == NK_FIELD or nd.k == NK_INDEX:
        let bt = type_of(cx, nd.a)
        if is_ref(bt):
            return is_mref(bt)
        return place_mut(cx, nd.a)
    return false

fn emit_assign(cx: &mut Cx, n: int, depth: int):
    let nd = cx.nodes[n]
    let tn0 = cx.nodes[nd.b]
    if tn0.k == NK_NAME:
        let vi8 = find_var(cx, tn0.sidx)
        if vi8 >= 0:
            cx.vars[vi8].chas = 0
    let vt = type_of(cx, nd.b)
    let et = type_of(cx, nd.c)
    let tgn = cx.nodes[nd.b]
    let mut skip_target = 0
    if tgn.k == NK_NAME:
        let vin = find_var(cx, tgn.sidx)
        if vin >= 0:
            if cx.vars[vin].dunin == 2:
                let tn3 = text(&cx, tgn.sidx)
                let nl5 = len(&tn3)
                let mut msg5 = to_str("cannot assign twice to immutable variable `") + clone(&tn3) + to_str("`")
                let mut lab5 = to_str("second assignment to `") + clone(&tn3) + to_str("`")
                let c5 = dg_last_col(&cx.src, nd.line, &tn3)
                let mut hl5 = to_str("declare it with `let mut ") + clone(&tn3) + to_str("`")
                let mut fresh = 1
                let cd4 = to_str("0204")
                if dg_dup(cx, nd.line, &cd4, &msg5) == 1:
                    fresh = 0
                err_span(cx, nd.line, to_str("0204"), msg5, c5, nl5, lab5, hl5)
                let mut dl5 = dg_let_line(&cx.src, &tn3, nd.line)
                if fresh == 0:
                    dl5 = -1
                if dl5 > 0:
                    let dc5 = dg_name_col(&cx.src, dl5, &tn3)
                    let mut nt5 = to_str("`") + tn3 + to_str("` is declared without `mut`")
                    diag_note(cx, dl5, dc5, nl5, nt5)
                skip_target = 1
            elif cx.vars[vin].dunin == 1:
                cx.vars[vin].dunin = 2
                skip_target = 1
    if skip_target == 0 and not place_mut(cx, nd.b):
        let tgt = cx.nodes[nd.b]
        if tgt.k == NK_NAME:
            let tn = text(&cx, tgt.sidx)
            let nn2 = clone(&tn)
            let mut help = to_str("declare it with `let mut ") + clone(&tn) + to_str("`")
            let mut msg4 = to_str("cannot assign to `") + clone(&tn) + to_str("`, as `") + tn
            msg4 += to_str("` is not declared as mutable")
            err_full(cx, nd.line, to_str("0204"), msg4, to_str("cannot assign"), help)
            let dl = dg_let_line(&cx.src, &nn2, nd.line)
            if dl > 0:
                let nl2 = len(&nn2)
                let nc2 = dg_name_col(&cx.src, dl, &nn2)
                let mut nt = to_str("`") + nn2 + to_str("` is declared immutable here")
                diag_note(cx, dl, nc2, nl2, nt)
        else:
            let mut path = to_str("?")
            let mut rt = nd.b
            while rt >= 0:
                let rn2 = cx.nodes[rt]
                if rn2.k == NK_FIELD:
                    if path == to_str("?"):
                        path = text(&cx, rn2.sidx)
                    else:
                        path = text(&cx, rn2.sidx) + to_str(".") + path
                    rt = rn2.a
                elif rn2.k == NK_NAME:
                    if path == to_str("?"):
                        path = text(&cx, rn2.sidx)
                    else:
                        path = text(&cx, rn2.sidx) + to_str(".") + path
                    rt = -1
                else:
                    rt = -1
            let mut msg = to_str("cannot assign to `") + clone(&path) + to_str("`, which is behind a `&` reference")
            let rn3 = to_str("?")
            let mut rt2 = nd.b
            while rt2 >= 0:
                let rr = cx.nodes[rt2]
                if rr.k == NK_FIELD or rr.k == NK_NAME:
                    if rr.k == NK_NAME:
                        break
                    rt2 = rr.a
                else:
                    break
            let rootn = text(&cx, cx.nodes[rt2].sidx)
            let mut lab = to_str("`") + clone(&rootn) + to_str("` is a shared (read-only) reference")
            err_full(cx, nd.line, to_str("0204"), msg, lab,
                        to_str("take the parameter as `&mut` if the function needs to modify it"))
            let dl2 = dg_name_line(&cx.src, &rootn, nd.line)
            if dl2 > 0:
                let nc3 = dg_param_col(&cx.src, dl2, &rootn)
                let nrl = len(&rootn)
                let mut nt3 = to_str("`") + rootn + to_str("` declared here")
                diag_note(cx, dl2, nc3, nrl, nt3)
        return
    let op0 = base_op(nd.a)
    if op0 != 0 and (deref_ty(vt) == TY_STR or deref_ty(et) == TY_STR):
        if vt != TY_STR:
            let lt = ty_show(cx, nd.b, vt)
            let rt = ty_show(cx, nd.c, et)
            err_at(cx, nd.line, to_str("0101"),
                      to_str("cannot apply compound assignment to `") + lt + to_str("` with `") + rt + to_str("`"),
                      2, to_str("mismatched operand types"), to_str(""))
            return
        if deref_ty(et) != TY_STR:
            let lt2 = ty_show(cx, nd.b, vt)
            let rt2 = ty_show(cx, nd.c, et)
            err_at(cx, nd.line, to_str("0101"),
                      to_str("cannot apply compound assignment to `") + lt2 + to_str("` with `") + rt2 + to_str("`"),
                      2, to_str("mismatched operand types"), to_str(""))
            return
        if op0 != OP_PLUS:
            let on2 = op_name(op0)
            let lt3 = ty_show(cx, nd.b, vt)
            let rt3 = ty_show(cx, nd.c, et)
            err_at(cx, nd.line, to_str("0101"),
                      to_str("cannot apply compound assignment to `") + lt3 + to_str("` with `") + rt3 + to_str("`"),
                      2, to_str("mismatched operand types"),
                      to_str("only `+=` joins strings"))
            return
        indent(cx, depth)
        cx.out += "fs_append(&("
        emit_expr(cx, nd.b)
        cx.out += "), "
        emit_expr(cx, nd.c)
        cx.out += ");\n"
        return
    if not arg_ok(et, vt) and et != TY_ERR and vt != TY_ERR:
        let vn = ty_name(cx, vt)
        let en = ty_name(cx, et)
        let vnode = cx.nodes[nd.c]
        let mut vtxt = to_str("")
        if vnode.k == NK_NAME:
            vtxt = text(&cx, vnode.sidx)
        elif vnode.k == NK_STRLIT:
            let raw = text(&cx, vnode.sidx)
            vtxt = to_str("\"") + clone(&raw) + to_str("\"")
        elif vnode.k == NK_INTLIT:
            vtxt = to_str(vnode.a)
        let mut c1 = -1
        let mut l1 = 1
        if len(&vtxt) > 0:
            c1 = dg_last_col(&cx.src, nd.line, &vtxt)
            l1 = len(&vtxt)
        if c1 < 0:
            let lt = dg_line_text(&cx.src, nd.line)
            let ep = dg_find(&lt, "=")
            if ep >= 0:
                c1 = ep + 3
            else:
                c1 = dg_first_nb(&lt)
        let mut m2 = to_str("mismatched types: expected `") + clone(&vn) + to_str("`, found `") + clone(&en) + to_str("`")
        let mut l2 = to_str("expected `") + clone(&vn) + to_str("`, found `") + en + to_str("`")
        err_span(cx, nd.line, to_str("0101"), m2, c1, l1, l2, to_str(""))
        return
    let op = base_op(nd.a)
    indent(cx, depth)
    if op == 0:
        emit_expr(cx, nd.b)
        cx.out += " = "
        emit_expr(cx, nd.c)
        cx.out += ";\n"
        return
    if vt == TY_STR:
        if op != OP_PLUS:
            err(cx, nd.line, to_str("only `+=` is available for str"))
            return
        cx.out += "fs_append(&("
        emit_expr(cx, nd.b)
        cx.out += "), "
        emit_expr(cx, nd.c)
        cx.out += ");\n"
        return
    if vt == TY_INT:
        let fnm = iname(op)
        emit_expr(cx, nd.b)
        cx.out += " = "
        cx.out += &fnm
        cx.out += "("
        emit_expr(cx, nd.b)
        cx.out += ", "
        emit_expr(cx, nd.c)
        cx.out += ");\n"
        return
    let on = op_name(op)
    emit_expr(cx, nd.b)
    cx.out += " "
    cx.out += &on
    cx.out += "= "
    emit_expr(cx, nd.c)
    cx.out += ";\n"

fn emit_if(cx: &mut Cx, n: int, depth: int):
    let nd = cx.nodes[n]
    indent(cx, depth)
    cx.out += "if ("
    check_cond(cx, nd.a, to_str("the condition of `if`"), nd.line)
    emit_expr(cx, nd.a)
    cx.out += ") {\n"
    emit_block(cx, nd.b, depth + 1)
    let mut alt = nd.c
    while alt >= 0:
        let an = cx.nodes[alt]
        indent(cx, depth)
        if an.k == NK_ELSE:
            cx.out += "} else {\n"
            emit_block(cx, an.b, depth + 1)
            alt = -1
        else:
            cx.out += "} else if ("
            check_cond(cx, an.a, to_str("the condition of `elif`"), an.line)
            emit_expr(cx, an.a)
            cx.out += ") {\n"
            emit_block(cx, an.b, depth + 1)
            alt = an.c
    indent(cx, depth)
    cx.out += "}\n"

fn emit_foreach(cx: &mut Cx, n: int, depth: int):
    let nd = cx.nodes[n]
    let it = type_of(cx, nd.a)
    let mut et = TY_ERR
    if is_arr(it):
        et = arr_elem(cx, it)
    elif is_list(it):
        et = list_elem(it)
    else:
        if it != TY_ERR:
            let tn = ty_name(&cx, it)
            let mut m6 = to_str("cannot iterate over a value of type `") + clone(&tn) + to_str("`")
            let an6 = cx.nodes[nd.a]
            let mut inm6 = to_str("")
            if an6.k == NK_NAME:
                inm6 = text(&cx, an6.sidx)
            elif an6.k == NK_INTLIT:
                inm6 = to_str(an6.a)
            let mut c6 = -1
            if len(&inm6) > 0:
                c6 = dg_last_col(&cx.src, nd.line, &inm6)
            if c6 < 0:
                let lt6 = dg_line_text(&cx.src, nd.line)
                c6 = dg_first_nb(&lt6)
            err_span(cx, nd.line, to_str("0101"), m6, c6, 1,
                        to_str("not an array, list or range"),
                        to_str("use `for i in 0..n:` for a counting loop"))
        return
    let iv = to_str("k_") + to_str(n)
    indent(cx, depth)
    cx.out += "for (int64_t "
    cx.out += &iv
    cx.out += " = 0; "
    cx.out += &iv
    cx.out += " < ("
    emit_expr(cx, nd.a)
    cx.out += ").n; "
    cx.out += &iv
    cx.out += "++) {\n"
    indent(cx, depth + 1)
    let etc = cty(&cx, et)
    cx.out += &etc
    cx.out += " v_"
    emit_name(cx, nd.sidx)
    cx.out += " = FS_IDX("
    emit_expr(cx, nd.a)
    cx.out += ", "
    cx.out += &iv
    cx.out += ");\n"
    let base = len(&cx.vars)
    let saved = cx.sbase
    cx.sbase = base
    declare(cx, nd.sidx, et, 0)
    emit_stmt(cx, nd.c, depth + 1)
    cx.sbase = saved
    restore(cx, base)
    indent(cx, depth)
    cx.out += "}\n"

fn emit_while(cx: &mut Cx, n: int, depth: int):
    let nd = cx.nodes[n]
    indent(cx, depth)
    cx.out += "while ("
    check_cond(cx, nd.a, to_str("the condition of `while`"), nd.line)
    emit_expr(cx, nd.a)
    cx.out += ") {\n"
    emit_block(cx, nd.b, depth + 1)
    indent(cx, depth)
    cx.out += "}\n"

fn emit_for(cx: &mut Cx, n: int, depth: int):
    let nd = cx.nodes[n]
    if nd.b < 0:
        emit_foreach(cx, n, depth)
        return
    indent(cx, depth)
    cx.out += "for (int64_t v_"
    emit_name(cx, nd.sidx)
    cx.out += " = "
    let ft = type_of(cx, nd.a)
    if ft != TY_INT and ft != TY_ERR:
        err_expect(cx, nd.line, to_str("the start of a `for` range"), to_str("int"), ft)
    emit_expr(cx, nd.a)
    cx.out += "; v_"
    emit_name(cx, nd.sidx)
    cx.out += " < "
    let tt = type_of(cx, nd.b)
    if tt != TY_INT and tt != TY_ERR:
        err_expect(cx, nd.line, to_str("the end of a `for` range"), to_str("int"), tt)
    emit_expr(cx, nd.b)
    cx.out += "; v_"
    emit_name(cx, nd.sidx)
    cx.out += "++) {\n"
    let base = len(&cx.vars)
    let saved = cx.sbase
    cx.sbase = base
    declare(cx, nd.sidx, TY_INT, 0)
    emit_stmt(cx, nd.c, depth + 1)
    cx.sbase = saved
    restore(cx, base)
    indent(cx, depth)
    cx.out += "}\n"

fn dg_return_col(tx: &str) -> int:
    let i = dg_find(&tx, "return ")
    if i < 0:
        return dg_first_nb(&tx)
    let mut c = i + 8
    while c <= len(&tx):
        if char_at(&tx, c - 1) != 32:
            return c
        c += 1
    return c

fn emit_ret(cx: &mut Cx, n: int, depth: int):
    let nd = cx.nodes[n]
    indent(cx, depth)
    if nd.a < 0:
        if cx.cur_ret != TY_VOID and cx.cur_ret != TY_ERR:
            let rtn = ty_name(&cx, cx.cur_ret)
            err(cx, nd.line, to_str("this function must return ") + rtn)
        cx.out += "--w_depth;\n"
        indent(cx, depth)
        cx.out += "return;\n"
        return
    let t = type_of(cx, nd.a)
    if cx.cur_ret == TY_VOID:
        if t != TY_ERR:
            let fnn0 = text(&cx, cx.cur_fnn)
            let vnode2 = cx.nodes[nd.a]
            let mut vtxt2 = to_str("")
            if vnode2.k == NK_NAME:
                vtxt2 = text(&cx, vnode2.sidx)
            elif vnode2.k == NK_INTLIT:
                vtxt2 = to_str(vnode2.a)
            let mut c2 = -1
            if len(&vtxt2) > 0:
                c2 = dg_last_col(&cx.src, nd.line, &vtxt2)
            let mut l2b = len(&vtxt2)
            if c2 < 0:
                let lt2 = dg_line_text(&cx.src, nd.line)
                c2 = dg_first_nb(&lt2)
                l2b = 1
            let mut m3 = to_str("function `") + clone(&fnn0) + to_str("` returns nothing, but a value is returned")
            let mut h3 = to_str("add a return type: `fn ") + clone(&fnn0) + to_str("(...) -> int:`")
            err_span(cx, nd.line, to_str("0101"), m3, c2, l2b, to_str("unexpected return value"), h3)
    elif t != TY_ERR and t != cx.cur_ret:
        let want = ty_name(&cx, cx.cur_ret)
        let got = ty_show(cx, nd.a, t)
        let mut msg = to_str("mismatched types: expected `") + clone(&want) + to_str("`, found `") + clone(&got) + to_str("`")
        let mut lab = to_str("expected `") + clone(&want) + to_str("`, found `") + got + to_str("`")
        let tx = dg_line_text(&cx.src, nd.line)
        let rp = dg_return_col(&tx)
        let rl = len(&tx) - rp + 1
        let mut hl = to_str("")
        if is_ref(t) and ref_inner(t) == cx.cur_ret:
            let txt = dg_text_at(&cx.src, nd.line, rp, rl)
            hl = to_str("dereference the reference with `*") + txt + to_str("`")
        elif t == TY_FLOAT and cx.cur_ret == TY_INT:
            let txt2 = dg_text_at(&cx.src, nd.line, rp, rl)
            hl = to_str("convert it with `to_int(") + txt2 + to_str(")`")
        elif t == TY_INT and cx.cur_ret == TY_FLOAT:
            let txt3 = dg_text_at(&cx.src, nd.line, rp, rl)
            hl = to_str("convert it with `to_float(") + txt3 + to_str(")`")
        err_span(cx, nd.line, to_str("0101"), msg, rp, rl, lab, hl)
    let rty = cty(&cx, cx.cur_ret)
    indent(cx, depth)
    cx.out += "--w_depth;\n"
    indent(cx, depth)
    cx.out += "return "
    emit_expr(cx, nd.a)
    cx.out += ";\n"


const RES_MAX_ARRAY = 1048576

fn res_col(cx: &Cx, line: int) -> int:
    let tx = dg_line_text(&cx.src, line)
    return dg_first_nb(&tx)

fn res_trim_len(cx: &Cx, line: int) -> int:
    let tx = dg_line_text(&cx.src, line)
    let mut e = len(&tx)
    let mut go = true
    while go and e > 0:
        let c = char_at(&tx, e - 1)
        if c == 32 or c == 9 or c == 13:
            e -= 1
        else:
            go = false
    let s = dg_first_nb(&tx)
    return e - s + 1

fn res_is_true(cx: &Cx, n: int) -> bool:
    if n < 0:
        return false
    let nd = cx.nodes[n]
    if nd.k == NK_BOOL and nd.a != 0:
        return true
    return false

fn res_has_call(cx: &Cx, n: int) -> bool:
    if n < 0:
        return false
    let nd = cx.nodes[n]
    if nd.k == NK_CALL or nd.k == NK_MCALL:
        return true
    if nd.k == NK_BIN:
        if res_has_call(cx, nd.b) == true:
            return true
        return res_has_call(cx, nd.c)
    if nd.k == NK_UN or nd.k == NK_DEREF or nd.k == NK_ADDR:
        return res_has_call(cx, nd.b)
    if nd.k == NK_FIELD or nd.k == NK_INDEX:
        if res_has_call(cx, nd.a) == true:
            return true
        return res_has_call(cx, nd.b)
    return false

fn res_cvars(cx: &Cx, n: int, out: &mut list[int]):
    if n < 0:
        return
    let nd = cx.nodes[n]
    if nd.k == NK_NAME:
        push(out, nd.sidx)
        return
    if nd.k == NK_BIN:
        res_cvars(cx, nd.b, out)
        res_cvars(cx, nd.c, out)
        return
    if nd.k == NK_UN or nd.k == NK_DEREF or nd.k == NK_ADDR:
        res_cvars(cx, nd.b, out)
        return
    if nd.k == NK_FIELD or nd.k == NK_INDEX:
        res_cvars(cx, nd.a, out)
        res_cvars(cx, nd.b, out)
        return

fn res_has_ret(cx: &Cx, head: int) -> bool:
    let mut i = head
    while i >= 0:
        let nd = cx.nodes[i]
        if nd.k == NK_RET:
            return true
        if nd.k == NK_IF:
            if res_has_ret(cx, nd.b) == true:
                return true
            let mut alt = nd.c
            while alt >= 0:
                let an = cx.nodes[alt]
                if res_has_ret(cx, an.b) == true:
                    return true
                alt = an.c
        elif nd.k == NK_MATCH:
            let mut c = nd.b
            while c >= 0:
                if res_has_ret(cx, cx.nodes[c].a) == true:
                    return true
                c = cx.nodes[c].nx
        elif nd.k == NK_WHILE:
            if res_has_ret(cx, nd.b) == true:
                return true
        elif nd.k == NK_FOR:
            if res_has_ret(cx, nd.c) == true:
                return true
        i = nd.nx
    return false

fn res_has_break(cx: &Cx, head: int) -> bool:
    let mut i = head
    while i >= 0:
        let nd = cx.nodes[i]
        if nd.k == NK_BREAK:
            return true
        if nd.k == NK_IF:
            if res_has_break(cx, nd.b) == true:
                return true
            let mut alt = nd.c
            while alt >= 0:
                let an = cx.nodes[alt]
                if res_has_break(cx, an.b) == true:
                    return true
                alt = an.c
        elif nd.k == NK_MATCH:
            let mut c = nd.b
            while c >= 0:
                if res_has_break(cx, cx.nodes[c].a) == true:
                    return true
                c = cx.nodes[c].nx
        i = nd.nx
    return false

fn res_tgt_is(cx: &Cx, n: int, sidx: int) -> bool:
    if n < 0:
        return false
    let nd = cx.nodes[n]
    if nd.k == NK_NAME:
        if nd.sidx == sidx:
            return true
        return false
    if nd.k == NK_FIELD or nd.k == NK_INDEX:
        return res_tgt_is(cx, nd.a, sidx)
    if nd.k == NK_DEREF:
        return res_tgt_is(cx, nd.b, sidx)
    return false

fn res_addr_is(cx: &Cx, n: int, sidx: int) -> bool:
    if n < 0:
        return false
    let nd = cx.nodes[n]
    if nd.k == NK_ADDR:
        if nd.b == 1 and res_tgt_is(cx, nd.a, sidx) == true:
            return true
        return false
    if nd.k == NK_CALL or nd.k == NK_MCALL or nd.k == NK_STRUCTLIT or nd.k == NK_ARRLIT:
        let mut a0 = nd.a
        while a0 >= 0:
            if res_addr_is(cx, a0, sidx) == true:
                return true
            a0 = cx.nodes[a0].nx
        return false
    return false

fn res_modifies(cx: &Cx, head: int, sidx: int) -> bool:
    let mut i = head
    while i >= 0:
        let nd = cx.nodes[i]
        if nd.k == NK_ASSIGN:
            if res_tgt_is(cx, nd.b, sidx) == true:
                return true
            if res_addr_is(cx, nd.c, sidx) == true:
                return true
        elif nd.k == NK_CALL or nd.k == NK_MCALL:
            if res_addr_is(cx, i, sidx) == true:
                return true
        elif nd.k == NK_IF:
            if res_modifies(cx, nd.b, sidx) == true:
                return true
            let mut alt = nd.c
            while alt >= 0:
                let an = cx.nodes[alt]
                if res_modifies(cx, an.b, sidx) == true:
                    return true
                alt = an.c
        elif nd.k == NK_WHILE:
            if res_modifies(cx, nd.b, sidx) == true:
                return true
        elif nd.k == NK_FOR:
            if res_modifies(cx, nd.c, sidx) == true:
                return true
        elif nd.k == NK_MATCH:
            let mut c = nd.b
            while c >= 0:
                if res_modifies(cx, cx.nodes[c].a, sidx) == true:
                    return true
                c = cx.nodes[c].nx
        i = nd.nx
    return false

fn res_growth(cx: &Cx, head: int) -> int:
    let mut i = head
    while i >= 0:
        let nd = cx.nodes[i]
        if nd.k == NK_CALL and nd.sidx >= 0:
            let nx1 = text(&cx, nd.sidx)
            let nm = base_name(&nx1)
            if nm == "push":
                return nd.line
        elif nd.k == NK_IF:
            let gl = res_growth(cx, nd.b)
            if gl > 0:
                return gl
            let mut alt = nd.c
            while alt >= 0:
                let an = cx.nodes[alt]
                let g2 = res_growth(cx, an.b)
                if g2 > 0:
                    return g2
                alt = an.c
        elif nd.k == NK_WHILE:
            let g3 = res_growth(cx, nd.b)
            if g3 > 0:
                return g3
        elif nd.k == NK_FOR:
            let g4 = res_growth(cx, nd.c)
            if g4 > 0:
                return g4
        elif nd.k == NK_MATCH:
            let mut c = nd.b
            while c >= 0:
                let g5 = res_growth(cx, cx.nodes[c].a)
                if g5 > 0:
                    return g5
                c = cx.nodes[c].nx
        i = nd.nx
    return -1


fn res_call_len(cx: &Cx, line: int, name: &str) -> int:
    let tx = dg_line_text(&cx.src, line)
    let c = lt_find_from(&tx, name, 0)
    if c < 0:
        return len(name)
    let mut i = c + len(name)
    let mut depth = 0
    let mut e = c + len(name) - 1
    while i < len(&tx):
        let ch = char_at(&tx, i)
        if ch == 40:
            depth += 1
        elif ch == 41:
            depth -= 1
            if depth == 0:
                e = i
                i = len(&tx)
        i += 1
    if e <= c:
        return len(name)
    return e - c + 1

fn rec_e(cx: &Cx, n: int, tsym: int) -> bool:
    if n < 0:
        return false
    let nd = cx.nodes[n]
    if nd.k == NK_CALL:
        if nd.sidx == tsym:
            return true
        let mut a0 = nd.a
        while a0 >= 0:
            if rec_e(cx, a0, tsym) == true:
                return true
            a0 = cx.nodes[a0].nx
        return false
    if nd.k == NK_BIN:
        if nd.a == OP_AND or nd.a == OP_OR:
            return rec_e(cx, nd.b, tsym)
        if rec_e(cx, nd.b, tsym) == true:
            return true
        return rec_e(cx, nd.c, tsym)
    if nd.k == NK_ARRLIT or nd.k == NK_STRUCTLIT:
        let mut a0 = nd.a
        while a0 >= 0:
            if rec_e(cx, a0, tsym) == true:
                return true
            a0 = cx.nodes[a0].nx
        return false
    if nd.k == NK_INTLIT or nd.k == NK_FLOATLIT or nd.k == NK_STRLIT or nd.k == NK_BOOL:
        return false
    if nd.k == NK_NAME:
        return false
    if nd.k == NK_FIELD:
        return rec_e(cx, nd.b, tsym)
    if nd.k == NK_INDEX:
        if rec_e(cx, nd.a, tsym) == true:
            return true
        return rec_e(cx, nd.b, tsym)
    if nd.k == NK_UN:
        return rec_e(cx, nd.b, tsym)
    if nd.k == NK_DEREF or nd.k == NK_ADDR:
        return rec_e(cx, nd.a, tsym)
    if nd.k == NK_MCALL:
        if nd.sidx == tsym:
            return true
        if rec_e(cx, nd.a, tsym) == true:
            return true
        return rec_e(cx, nd.b, tsym)
    return false

fn rec_blk(cx: &Cx, head: int, tsym: int, cal: &mut list[int], skp: &mut list[int]) -> int:
    let mut leak = 0
    let mut i = head
    while i >= 0:
        let nd = cx.nodes[i]
        leak += rec_s(cx, i, tsym, cal, skp)
        i = cx.nodes[i].nx
    return leak

fn rec_chain(cx: &Cx, alt: int, tsym: int, cal: &mut list[int], skp: &mut list[int]) -> int:
    if alt < 0:
        return 0
    let an = cx.nodes[alt]
    if an.k == NK_ELSE:
        return rec_blk(cx, an.b, tsym, cal, skp)
    let pre = cal[0]
    let mut b1 = list[int]()
    push(&mut b1, pre)
    let mut b2 = list[int]()
    push(&mut b2, pre)
    let mut leak = rec_blk(cx, an.b, tsym, &mut b1, skp)
    leak += rec_chain(cx, an.c, tsym, &mut b2, skp)
    cal[0] = 0
    if b1[0] == 1 and b2[0] == 1:
        cal[0] = 1
    return leak

fn rec_s(cx: &Cx, i: int, tsym: int, cal: &mut list[int], skp: &mut list[int]) -> int:
    let nd = cx.nodes[i]
    if nd.k == NK_LET:
        if cal[0] == 0 and rec_e(cx, nd.b, tsym) == true:
            cal[0] = 1
        return 0
    if nd.k == NK_CALL or nd.k == NK_MCALL:
        if cal[0] == 0 and rec_e(cx, i, tsym) == true:
            cal[0] = 1
        return 0
    if nd.k == NK_ASSIGN:
        if cal[0] == 0:
            if rec_e(cx, nd.c, tsym) == true:
                cal[0] = 1
            elif rec_e(cx, nd.b, tsym) == true:
                cal[0] = 1
        return 0
    if nd.k == NK_RET:
        let mut leak = 0
        if cal[0] == 0:
            if rec_e(cx, nd.a, tsym) == false:
                leak = 1
        cal[0] = 1
        return leak
    if nd.k == NK_IF:
        if cal[0] == 0 and rec_e(cx, nd.a, tsym) == true:
            cal[0] = 1
        if nd.a >= 0:
            let c0 = cx.nodes[nd.a]
            if c0.k == NK_BOOL:
                if c0.a != 0:
                    return rec_blk(cx, nd.b, tsym, cal, skp)
                if nd.c >= 0:
                    return rec_chain(cx, nd.c, tsym, cal, skp)
                return 0
        let pre = cal[0]
        let mut b1 = list[int]()
        push(&mut b1, pre)
        let mut b2 = list[int]()
        push(&mut b2, pre)
        let mut leak = rec_blk(cx, nd.b, tsym, &mut b1, skp)
        leak += rec_chain(cx, nd.c, tsym, &mut b2, skp)
        cal[0] = 0
        if b1[0] == 1 and b2[0] == 1:
            cal[0] = 1
        return leak
    if nd.k == NK_WHILE or nd.k == NK_FOR:
        if cal[0] == 0:
            if rec_e(cx, nd.a, tsym) == true:
                cal[0] = 1
            elif rec_e(cx, nd.b, tsym) == true:
                cal[0] = 1
        let mut runs = 0
        if nd.k == NK_WHILE:
            if nd.a >= 0:
                let c0 = cx.nodes[nd.a]
                if c0.k == NK_BOOL:
                    if c0.a == 0:
                        return 0
                    runs = 1
        else:
            if nd.b < 0:
                runs = 0
            else:
                runs = 1
        let outer = skp[0]
        let mut c = list[int]()
        push(&mut c, cal[0])
        skp[0] = 0
        let mut body = nd.b
        if nd.k == NK_FOR:
            body = nd.c
        let leak = rec_blk(cx, body, tsym, &mut c, skp)
        if runs == 1 and skp[0] == 0:
            cal[0] = c[0]
        skp[0] = outer
        return leak
    if nd.k == NK_BREAK or nd.k == NK_CONTINUE:
        if cal[0] == 0:
            skp[0] = 1
        cal[0] = 1
        return 0
    return 0

fn rec_always(cx: &Cx, fnode: int, tsym: int) -> bool:
    let mut cal = list[int]()
    push(&mut cal, 0)
    let mut skp = list[int]()
    push(&mut skp, 0)
    let fb0 = cx.nodes[fnode].c
    let leak = rec_blk(cx, fb0, tsym, &mut cal, &mut skp)
    if leak == 0 and cal[0] == 1:
        return true
    return false

fn rec_collect(cx: &Cx, n: int, out: &mut list[int]):
    if n < 0:
        return
    let nd = cx.nodes[n]
    if nd.k == NK_CALL or nd.k == NK_MCALL:
        if nd.sidx >= 0:
            let mut dup = 0
            let mut k = 0
            while k < len(out):
                if out[k] == nd.sidx:
                    dup = 1
                k += 1
            if dup == 0:
                push(out, nd.sidx)
    if nd.k == NK_LET:
        rec_collect(cx, nd.b, out)
        return
    if nd.k == NK_RET:
        rec_collect(cx, nd.a, out)
        return
    if nd.k == NK_ASSIGN:
        rec_collect(cx, nd.b, out)
        rec_collect(cx, nd.c, out)
        return
    if nd.k == NK_IF:
        rec_collect(cx, nd.a, out)
        rec_collect_stmts(cx, nd.b, out)
        let mut alt = nd.c
        while alt >= 0:
            let an = cx.nodes[alt]
            rec_collect(cx, an.a, out)
            rec_collect_stmts(cx, an.b, out)
            alt = an.c
        return
    if nd.k == NK_WHILE:
        rec_collect(cx, nd.a, out)
        rec_collect_stmts(cx, nd.b, out)
        return
    if nd.k == NK_FOR:
        rec_collect(cx, nd.a, out)
        rec_collect(cx, nd.b, out)
        rec_collect_stmts(cx, nd.c, out)
        return
    if nd.k == NK_MATCH:
        rec_collect(cx, nd.a, out)
        let mut c = nd.b
        while c >= 0:
            rec_collect_stmts(cx, cx.nodes[c].a, out)
            c = cx.nodes[c].nx
        return
    if nd.k == NK_CALL or nd.k == NK_STRUCTLIT or nd.k == NK_ARRLIT:
        let mut a0 = nd.a
        while a0 >= 0:
            rec_collect(cx, a0, out)
            a0 = cx.nodes[a0].nx
        return
    if nd.k == NK_MCALL:
        rec_collect(cx, nd.a, out)
        rec_collect(cx, nd.b, out)
        return
    if nd.k == NK_FIELD or nd.k == NK_UN:
        rec_collect(cx, nd.b, out)
        return
    if nd.k == NK_INDEX:
        rec_collect(cx, nd.a, out)
        rec_collect(cx, nd.b, out)
        return
    if nd.k == NK_DEREF or nd.k == NK_ADDR:
        rec_collect(cx, nd.a, out)
        return
    if nd.k == NK_BIN:
        rec_collect(cx, nd.b, out)
        rec_collect(cx, nd.c, out)
        return

fn rec_collect_stmts(cx: &Cx, head: int, out: &mut list[int]):
    let mut i = head
    while i >= 0:
        rec_collect(cx, i, out)
        i = cx.nodes[i].nx

fn rec_find_line(cx: &Cx, n: int, tsym: int, found: &mut list[int]):
    if n < 0:
        return
    let nd = cx.nodes[n]
    if nd.k == NK_CALL or nd.k == NK_MCALL:
        if nd.sidx == tsym:
            found[0] = nd.line
    if nd.k == NK_LET:
        rec_find_line(cx, nd.b, tsym, found)
        return
    if nd.k == NK_RET:
        rec_find_line(cx, nd.a, tsym, found)
        return
    if nd.k == NK_ASSIGN:
        rec_find_line(cx, nd.b, tsym, found)
        rec_find_line(cx, nd.c, tsym, found)
        return
    if nd.k == NK_IF:
        rec_find_line(cx, nd.a, tsym, found)
        rec_find_line_stmts(cx, nd.b, tsym, found)
        let mut alt = nd.c
        while alt >= 0:
            let an = cx.nodes[alt]
            rec_find_line(cx, an.a, tsym, found)
            rec_find_line_stmts(cx, an.b, tsym, found)
            alt = an.c
        return
    if nd.k == NK_WHILE:
        rec_find_line(cx, nd.a, tsym, found)
        rec_find_line_stmts(cx, nd.b, tsym, found)
        return
    if nd.k == NK_FOR:
        rec_find_line(cx, nd.a, tsym, found)
        rec_find_line(cx, nd.b, tsym, found)
        rec_find_line_stmts(cx, nd.c, tsym, found)
        return
    if nd.k == NK_MATCH:
        rec_find_line(cx, nd.a, tsym, found)
        let mut c = nd.b
        while c >= 0:
            rec_find_line_stmts(cx, cx.nodes[c].a, tsym, found)
            c = cx.nodes[c].nx
        return
    if nd.k == NK_CALL or nd.k == NK_STRUCTLIT or nd.k == NK_ARRLIT:
        let mut a0 = nd.a
        while a0 >= 0:
            rec_find_line(cx, a0, tsym, found)
            a0 = cx.nodes[a0].nx
        return
    if nd.k == NK_MCALL:
        rec_find_line(cx, nd.a, tsym, found)
        rec_find_line(cx, nd.b, tsym, found)
        return
    if nd.k == NK_FIELD or nd.k == NK_UN:
        rec_find_line(cx, nd.b, tsym, found)
        return
    if nd.k == NK_INDEX:
        rec_find_line(cx, nd.a, tsym, found)
        rec_find_line(cx, nd.b, tsym, found)
        return
    if nd.k == NK_DEREF or nd.k == NK_ADDR:
        rec_find_line(cx, nd.a, tsym, found)
        return
    if nd.k == NK_BIN:
        rec_find_line(cx, nd.b, tsym, found)
        rec_find_line(cx, nd.c, tsym, found)
        return

fn rec_find_line_stmts(cx: &Cx, head: int, tsym: int, found: &mut list[int]):
    let mut i = head
    while i >= 0:
        rec_find_line(cx, i, tsym, found)
        i = cx.nodes[i].nx

fn res_recur(cx: &mut Cx, prog: int):
    let mut fns = list[int]()
    let mut f = prog
    while f >= 0:
        let nd = cx.nodes[f]
        if nd.k == NK_FN and nd.d2 < 0:
            push(&mut fns, f)
        f = nd.nx
    let nf = len(&fns)
    if nf == 0:
        return
    let mut efrom = list[int]()
    let mut eto = list[int]()
    let mut i = 0
    while i < nf:
        let fn_i = fns[i]
        let mut calls = list[int]()
        let fb = cx.nodes[fn_i].c
        rec_collect_stmts(cx, fb, &mut calls)
        let mut k = 0
        while k < len(&calls):
            let g = calls[k]
            let mut j = 0
            while j < nf:
                if cx.nodes[fns[j]].sidx == g:
                    if rec_always(cx, fn_i, g) == true:
                        push(&mut efrom, i)
                        push(&mut eto, j)
                    j = nf
                else:
                    j += 1
            k += 1
        i += 1
    let mut done = list[int]()
    i = 0
    while i < nf:
        push(&mut done, 0)
        i += 1
    let mut s = 0
    while s < nf:
        if done[s] == 0:
            let mut prev = list[int]()
            let mut seen = list[int]()
            i = 0
            while i < nf:
                push(&mut prev, -1)
                push(&mut seen, 0)
                i += 1
            seen[s] = 1
            let mut stack = list[int]()
            push(&mut stack, s)
            let mut top = 1
            let mut found = 0
            let mut steps = 0
            while top > 0 and found == 0 and steps < nf * nf + 8:
                steps += 1
                top -= 1
                let u = stack[top]
                let mut k = 0
                while k < len(&efrom) and found == 0:
                    if efrom[k] == u:
                        let v = eto[k]
                        if v == s:
                            prev[s] = u
                            found = 1
                        elif seen[v] == 0:
                            seen[v] = 1
                            prev[v] = u
                            push(&mut stack, v)
                            top = len(&stack)
                    k += 1
            if found == 1:
                let mut chain = list[int]()
                push(&mut chain, s)
                done[s] = 1
                let mut x = prev[s]
                let mut guard = 0
                while x != s and guard < nf + 2:
                    done[x] = 1
                    push(&mut chain, x)
                    x = prev[x]
                    guard += 1
                res_report_cycle(cx, &fns, &chain)
        s += 1

fn res_fn_name(cx: &Cx, fnode: int) -> str:
    let nm0 = text(&cx, cx.nodes[fnode].sidx)
    return base_name(&nm0)

fn res_report_cycle(cx: &mut Cx, fns: &list[int], chain: &list[int]):
    let cl = len(chain)
    if cl == 0:
        return
    let fnode = fns[chain[0]]
    let fline = cx.nodes[fnode].line
    let nm = res_fn_name(cx, fnode)
    let mut mc = dg_find_col(&cx.src, fline, "fn ")
    if mc >= 0:
        mc += 3
    else:
        mc = dg_last_col(&cx.src, fline, &nm)
    let nl = len(&nm)
    if cl == 1:
        let tsym = cx.nodes[fnode].sidx
        let mut found = list[int]()
        push(&mut found, fline)
        let fb1 = cx.nodes[fnode].c
        rec_find_line_stmts(cx, fb1, tsym, &mut found)
        let cline = found[0]
        let mut lab = to_str("every execution of `") + clone(&nm) + to_str("` makes another recursive call, so the stack would overflow")
        let mut msg = to_str("infinite recursion: `") + clone(&nm) + to_str("` calls itself on every path (no base case)")
        err_span(cx, fline, to_str("0503"), msg, mc, nl, lab,
                    to_str("add a base case that returns before recursing, e.g. `if n <= 0: return 0`"))
        let ct = dg_line_text(&cx.src, cline)
        let mut clen = res_call_len(cx, cline, &nm)
        let mut cc = lt_find_from(&ct, &nm, 0)
        cc += 1
        if cc <= 0:
            cc = dg_first_nb(&ct)
        let mut nt = to_str("recursive call here")
        diag_note(cx, cline, cc, clen, nt)
        return
    let n0 = res_fn_name(cx, fnode)
    let mut names = to_str("`") + n0 + to_str("`")
    let mut k = cl - 1
    while k >= 1:
        let g = fns[chain[k]]
        let gn = res_fn_name(cx, g)
        names += to_str(" -> `") + gn + to_str("`")
        k -= 1
    let n1 = res_fn_name(cx, fnode)
    names += to_str(" -> `") + n1 + to_str("`")
    let mut lab2 = to_str("cycle: ") + names
    err_span(cx, fline, to_str("0503"),
                to_str("infinite recursion: functions call each other in a cycle on every path"),
                mc, nl, lab2,
                to_str("give at least one function in the cycle a base case that returns without recursing"))
    let mut q = 0
    while q < cl:
        let g = fns[chain[q]]
        let mut nx = chain[0]
        if q + 1 < cl:
            nx = chain[q + 1]
        let gn = res_fn_name(cx, g)
        let nn = res_fn_name(cx, fns[nx])
        let tsym = cx.nodes[fns[nx]].sidx
        let mut found = list[int]()
        push(&mut found, cx.nodes[g].line)
        let gb2 = cx.nodes[g].c
        rec_find_line_stmts(cx, gb2, tsym, &mut found)
        let cline = found[0]
        let ct = dg_line_text(&cx.src, cline)
        let mut clen = res_call_len(cx, cline, &nn)
        let mut cc = lt_find_from(&ct, &nn, 0)
        cc += 1
        if cc <= 0:
            cc = dg_first_nb(&ct)
        let mut nt = to_str("`") + gn + to_str("` calls `") + nn + to_str("` here")
        diag_note(cx, cline, cc, clen, nt)
        q += 1

fn res_while(cx: &mut Cx, n: int):
    let nd = cx.nodes[n]
    let cond = nd.a
    let body = nd.b
    if res_has_ret(cx, body) == true:
        return
    if res_has_break(cx, body) == true:
        return
    let mut why = to_str("")
    if res_is_true(cx, cond) == true:
        why = to_str("the condition is always `true` and the body has no `break` or `return`")
    else:
        if res_has_call(cx, cond) == true:
            return
        let mut cv = list[int]()
        res_cvars(cx, cond, &mut cv)
        if len(&cv) == 0:
            return
        let mut k = 0
        while k < len(&cv):
            if res_modifies(cx, body, cv[k]) == true:
                return
            k += 1
        why = to_str("nothing in the loop body changes the variables used by the condition, and the body has no `break` or `return`")
    let col = res_col(cx, nd.line)
    let gl = res_growth(cx, body)
    if gl > 0:
        let mut lab = to_str("infinite loop: ") + clone(&why)
        err_span(cx, nd.line, to_str("0502"),
                    to_str("unbounded allocation: this loop never ends and grows memory on every iteration"),
                    col, 5, lab,
                    to_str("bound the loop (e.g. `for i in 0..n:`) or add a `break` condition"))
        let gcol = res_col(cx, gl)
        let glen = res_trim_len(cx, gl)
        let mut nt = to_str("memory is allocated here on each iteration")
        diag_note(cx, gl, gcol, glen, nt)
    else:
        err_span(cx, nd.line, to_str("0501"), to_str("this loop can never terminate"), col, 5, why,
                    to_str("make the condition depend on something the loop changes, or add a `break`/`return`"))

fn res_loops(cx: &mut Cx, head: int):
    let mut i = head
    while i >= 0:
        let nd = cx.nodes[i]
        if nd.k == NK_WHILE:
            res_while(cx, i)
            res_loops(cx, nd.b)
        elif nd.k == NK_FOR:
            res_loops(cx, nd.c)
        elif nd.k == NK_IF:
            res_loops(cx, nd.b)
            let mut alt = nd.c
            while alt >= 0:
                let an = cx.nodes[alt]
                res_loops(cx, an.b)
                alt = an.c
        elif nd.k == NK_MATCH:
            let mut c = nd.b
            while c >= 0:
                let ca = cx.nodes[c].a
                res_loops(cx, ca)
                c = cx.nodes[c].nx
        i = nd.nx

fn res_check(cx: &mut Cx, prog: int):
    if cx.nerr == 0:
        res_recur(cx, prog)
    let mut f = prog
    while f >= 0:
        let nd = cx.nodes[f]
        if nd.k == NK_FN:
            if nd.d2 < 0:
                res_loops(cx, nd.c)
        f = nd.nx

fn emit_stmt(cx: &mut Cx, n: int, depth: int):
    let mut i = n
    while i >= 0:
        let nd = cx.nodes[i]
        if nd.k == NK_LET:
            emit_let(cx, i, depth)
        elif nd.k == NK_ASSIGN:
            emit_assign(cx, i, depth)
        elif nd.k == NK_IF:
            emit_if(cx, i, depth)
        elif nd.k == NK_MATCH:
            emit_match(cx, i, depth)
        elif nd.k == NK_WHILE:
            emit_while(cx, i, depth)
        elif nd.k == NK_FOR:
            emit_for(cx, i, depth)
        elif nd.k == NK_RET:
            emit_ret(cx, i, depth)
        elif nd.k == NK_BREAK:
            indent(cx, depth)
            cx.out += "break;\n"
        elif nd.k == NK_CONTINUE:
            indent(cx, depth)
            cx.out += "continue;\n"
        elif nd.k == NK_PASS:
            indent(cx, depth)
            cx.out += ";\n"
        elif nd.k == NK_CALL or nd.k == NK_MCALL:
            type_of(cx, i)
            indent(cx, depth)
            emit_expr(cx, i)
            cx.out += ";\n"
        i = nd.nx

fn emit_block(cx: &mut Cx, head: int, depth: int):
    let base = len(&cx.vars)
    let saved = cx.sbase
    cx.sbase = base
    emit_stmt(cx, head, depth)
    cx.sbase = saved
    restore(cx, base)

fn chain_returns(cx: &Cx, alt: int) -> bool:
    if alt < 0:
        return false
    let nd = cx.nodes[alt]
    if not always_returns(cx, nd.b):
        return false
    if nd.k == NK_ELSE:
        return true
    return chain_returns(cx, nd.c)

fn stmt_returns(cx: &Cx, n: int) -> bool:
    if n < 0:
        return false
    let nd = cx.nodes[n]
    if nd.k == NK_RET:
        return true
    if nd.k == NK_IF:
        if not chain_returns(cx, nd.c):
            return false
        return always_returns(cx, nd.b)
    if nd.k == NK_WHILE:
        if nd.a < 0:
            return false
        return always_returns(cx, nd.b)
    if nd.k == NK_MATCH:
        let mut c = nd.b
        if c < 0:
            return false
        while c >= 0:
            if not always_returns(cx, cx.nodes[c].a):
                return false
            c = cx.nodes[c].nx
        return true
    return false

fn always_returns(cx: &Cx, head: int) -> bool:
    if head < 0:
        return false
    let mut i = head
    while i >= 0:
        if stmt_returns(cx, i):
            return true
        i = cx.nodes[i].nx
    return false

fn collect_syms(cx: &mut Cx, prog: int):
    cx.syms = list[Sym]()
    let mut f = prog
    while f >= 0:
        let nd = cx.nodes[f]
        if builtin_name(cx, nd.sidx):
            err_name(cx, nd.line, to_str("`"), nd.sidx,
                        to_str("` is a builtin; pick another function name"))
        elif resolve_sym(cx, nd.sidx) >= 0:
            let fnm = text(&cx, nd.sidx)
            let si0 = resolve_sym(cx, nd.sidx)
            let fl = cx.syms[si0].line
            let mut m = to_str("function `") + clone(&fnm) + to_str("` is defined more than once")
            dg_dup_def(cx, nd.line, fl, to_str("0102"), m, to_str("fn "), clone(&fnm))
        else:
            push(&mut cx.syms, Sym(nd.sidx, nd.a, nd.b, nd.line, nd.d, nd.d2))
        f = nd.nx

fn emit_params(cx: &mut Cx, head: int):
    let mut p = head
    let mut first = 1
    while p >= 0:
        if first == 0:
            cx.out += ", "
        first = 0
        let pn = cx.nodes[p]
        let ct = cty(&cx, pn.a)
        cx.out += &ct
        cx.out += " v_"
        emit_name(cx, pn.sidx)
        p = pn.nx
    if first == 1:
        cx.out += "void"

fn emit_proto(cx: &mut Cx, f: int):
    let nd = cx.nodes[f]
    let ct = cty(&cx, nd.a)
    cx.out += "static "
    cx.out += &ct
    cx.out += " f_"
    let pfname = cname(&cx, nd.sidx)
    cx.out += &pfname
    cx.out += "("
    emit_params(cx, nd.b)
    cx.out += ");\n"

fn emit_fn(cx: &mut Cx, f: int):
    let nd = cx.nodes[f]
    cx.cur_mod = nd.d
    let ct = cty(&cx, nd.a)
    cx.out += "\nstatic "
    cx.out += &ct
    cx.out += " f_"
    let pfname = cname(&cx, nd.sidx)
    cx.out += &pfname
    cx.out += "("
    emit_params(cx, nd.b)
    cx.out += ") {\n"
    cx.out += "    if (++w_depth > w_depth_max) w_stack_overflow(0);\n"
    let base = len(&cx.vars)
    let saved_base = cx.sbase
    let saved_ret = cx.cur_ret
    cx.sbase = base
    cx.cur_ret = nd.a
    cx.cur_fnn = nd.sidx
    let mut p = nd.b
    while p >= 0:
        let pn = cx.nodes[p]
        declare(cx, pn.sidx, pn.a, pn.d)
        p = pn.nx
    emit_stmt(cx, nd.c, 1)
    if nd.a != TY_VOID and nd.a != TY_ERR:
        if not always_returns(cx, nd.c):
            let fnn = text(&cx, nd.sidx)
            let rt = ty_name(&cx, nd.a)
            let fc = dg_fn_col(&cx.src, nd.line)
            let fl = len(&fnn)
            let mut m1 = to_str("function `") + clone(&fnn) + to_str("` can reach its end without returning a value of type `")
            m1 += rt + to_str("`")
            err_span(cx, nd.line, to_str("0101"), m1, fc, fl,
                        to_str("not every path returns a value"),
                        to_str("add a `return` at the end of the function or in every branch"))
            cx.cur_ret = saved_ret
            cx.sbase = saved_base
            restore(cx, base)
            cx.out += "}\n"
            return
            err_full(cx, nd.line, to_str("0101"),
                        to_str("function `") + fnn + to_str("` can reach its end without returning a value of type `")
                        + rt + to_str("`"),
                        to_str("not every path returns a value"),
                        to_str("add a `return` at the end of the function or in every branch"))
    cx.cur_ret = saved_ret
    cx.sbase = saved_base
    restore(cx, base)
    cx.out += "    --w_depth;\n}\n"

fn list_depth(t: int) -> int:
    if is_list(t):
        return 1 + list_depth(list_elem(t))
    return 0

fn list_max_depth(cx: &Cx) -> int:
    let mut m = 0
    let mut i = 0
    while i < len(&cx.lists):
        let d = list_depth(cx.lists[i])
        if d > m:
            m = d
        i += 1
    return m

fn emit_struct_forward(cx: &mut Cx):
    let mut i = 0
    while i < len(&cx.structs):
        let nm = cname(&cx, cx.structs[i].sidx)
        cx.out += "typedef struct cf_"
        cx.out += &nm
        cx.out += " cf_"
        cx.out += &nm
        cx.out += ";\n"
        i += 1
    cx.out += "\n"

fn emit_list_types(cx: &mut Cx):
    let maxd = list_max_depth(cx)
    let mut depth = 1
    while depth <= maxd:
        let mut i = 0
        while i < len(&cx.lists):
            let lt = cx.lists[i]
            if list_depth(lt) == depth:
                let el = list_elem(lt)
                let ect = cty(&cx, el)
                let tag = ty_tag(&cx, el)
                cx.out += "typedef struct { "
                cx.out += &ect
                cx.out += " *p; int64_t n, cap; } cfl_"
                cx.out += &tag
                cx.out += ";\n"
            i += 1
        depth += 1
    cx.out += "\n"

fn emit_struct_defs(cx: &mut Cx):
    let mut i = 0
    while i < len(&cx.structs):
        let nm = cname(&cx, cx.structs[i].sidx)
        cx.out += "struct cf_"
        cx.out += &nm
        cx.out += " {\n"
        let mut f = cx.structs[i].fields
        while f >= 0:
            let fd = cx.nodes[f]
            let ct = cty(&cx, fd.a)
            let fname = text(&cx, fd.sidx)
            cx.out += "    "
            cx.out += &ct
            cx.out += " "
            cx.out += &fname
            cx.out += ";\n"
            f = fd.nx
        cx.out += "};\n\n"
        i += 1

fn list_func_text(cx: &Cx, lt: int) -> str:
    let el = list_elem(lt)
    let ect = cty(cx, el)
    let tag = ty_tag(cx, el)
    let mut s = to_str("")
    s += "static void cfl_" + tag + "_push(cfl_" + tag + " *l, " + ect + " v) {\n"
    s += "    if (l->n == l->cap) {\n"
    s += "        int64_t nc = l->cap ? l->cap * 2 : 8;\n"
    s += "        " + ect + " *p = (" + ect + " *)fs_alloc(nc * (int64_t)sizeof(" + ect + "));\n"
    s += "        if (l->n > 0) memcpy(p, l->p, (size_t)(l->n * (int64_t)sizeof(" + ect + ")));\n"
    s += "        l->p = p;\n        l->cap = nc;\n    }\n"
    s += "    l->p[l->n++] = v;\n}\n"
    s += "static " + ect + " cfl_" + tag + "_pop(cfl_" + tag + " *l) {\n"
    s += "    if (l->n <= 0) fs_die(\"pop from an empty list\");\n"
    s += "    l->n--;\n    return l->p[l->n];\n}\n"

    s += "static int64_t cfl_" + tag + "_len(const cfl_" + tag + " *l) { return l->n; }\n\n"
    return s

fn ty_has_struct(cx: &Cx, t: int) -> bool:
    if is_struct(t):
        return true
    if is_list(t):
        return ty_has_struct(cx, list_elem(t))
    if is_arr(t):
        let ae = arr_elem(cx, t)
        return ty_has_struct(cx, ae)
    return false

fn arr_depth(cx: &Cx, t: int) -> int:
    if is_arr(t):
        let ae = arr_elem(cx, t)
        return 1 + arr_depth(cx, ae)
    return 0

fn arr_max_depth(cx: &Cx) -> int:
    let mut m = 0
    let mut i = 0
    while i < len(&cx.arrs):
        let d = arr_depth(cx, cx.arrs[i].elem)
        if d > m:
            m = d
        i += 1
    return m

fn emit_arr_types(cx: &mut Cx, with_structs: int):
    let maxd = arr_max_depth(cx) + 1
    let mut depth = 0
    while depth <= maxd:
        let mut i = 0
        while i < len(&cx.arrs):
            let elem = cx.arrs[i].elem
            let at = TY_ARR_FLAG + i
            let mut want = 0
            if ty_has_struct(cx, elem):
                want = 1
            if want == with_structs and arr_depth(cx, elem) == depth:
                let ect = cty(&cx, elem)
                let tag = ty_tag(&cx, at)
                let n = cx.arrs[i].n
                let ns = to_str(n)
                cx.out += "typedef struct { "
                cx.out += &ect
                cx.out += " p["
                cx.out += &ns
                cx.out += "]; int64_t n; } cfa_"
                cx.out += &tag
                cx.out += ";\n"
            i += 1
        depth += 1
    cx.out += "\n"

fn emit_list_funcs(cx: &mut Cx):
    let maxd = list_max_depth(cx)
    let mut depth = 1
    while depth <= maxd:
        let mut i = 0
        while i < len(&cx.lists):
            let lt = cx.lists[i]
            if list_depth(lt) == depth:
                let txt = list_func_text(&cx, lt)
                cx.out += &txt
            i += 1
        depth += 1

fn emit_prelude(cx: &mut Cx):
    cx.out += "/* generated by FunC -- the self-hosted CodeFun compiler */\n"
    cx.out += "#include \"funrt.h\"\n\n"

fn resolve_globals(cx: &mut Cx):
    let mut i = 0
    while i < len(&cx.globals):
        let g = cx.globals[i]
        let mut ty = g.ty
        if ty == 0 or ty == TY_ERR:
            ty = type_of(cx, g.init)
        if ty == TY_ERR:
            ty = TY_INT
        cx.globals[i].ty = ty
        i += 1

fn emit_globals(cx: &mut Cx):
    if len(&cx.globals) == 0:
        return
    let mut i = 0
    while i < len(&cx.globals):
        let g = cx.globals[i]
        let gt = g.ty
        let et = type_of(cx, g.init)
        let mut ty = gt
        if ty == 0 or ty == TY_ERR:
            ty = et
        elif et != TY_ERR and ty != et:
            let nm = text(&cx, g.sidx)
            let want = ty_name(&cx, ty)
            let got = ty_name(&cx, et)
            err(cx, g.line, to_str("global `") + nm + to_str("` is declared ") + want
                   + to_str(" but its initialiser has type ") + got)
        let ct = cty(&cx, ty)
        cx.out += "static "
        cx.out += &ct
        cx.out += " g_"
        emit_name(cx, g.sidx)
        cx.out += ";\n"
        cx.globals[i].ty = ty
        i += 1
    cx.out += "\nstatic void cf_init_globals(void) {\n"
    i = 0
    while i < len(&cx.globals):
        let g2 = cx.globals[i]
        cx.out += "    g_"
        emit_name(cx, g2.sidx)
        cx.out += " = "
        emit_expr(cx, g2.init)
        cx.out += ";\n"
        i += 1
    cx.out += "}\n\n"

fn match_case_arity(cx: &Cx, cn: int) -> int:
    let mut n = 0
    let mut b = cx.nodes[cn].b
    while b >= 0:
        n += 1
        b = cx.nodes[b].nx
    return n

fn emit_match(cx: &mut Cx, n: int, depth: int):
    let nd = cx.nodes[n]
    let mt = type_of(cx, nd.a)
    let ei = enum_of_ty(cx, mt)
    let mut ok = ei >= 0
    if mt != TY_ERR and ei < 0:
        let nm = ty_name(&cx, mt)
        err(cx, nd.line, to_str("`match` needs an enum value, but this is a ") + nm)
        ok = false
    indent(cx, depth)
    cx.out += "{\n"
    let tmp = to_str("__m") + to_str(n)
    if ok:
        let ed = cx.enums[ei]
        let st = TY_STRUCT_BASE + struct_find(cx, ed.sidx)
        let stc = cty(&cx, st)
        indent(cx, depth + 1)
        cx.out += &stc
        cx.out += " "
        cx.out += &tmp
        cx.out += " = "
        emit_expr(cx, nd.a)
        cx.out += ";\n"
        let mut c = nd.b
        let mut seen = 0
        while c >= 0:
            let cn = cx.nodes[c]
            let vi = variant_find(cx, ed.sidx, cn.sidx)
            if vi < 0:
                err_name(cx, cn.line, to_str("`"), cn.sidx, to_str("` is not a variant of this enum"))
                c = cn.nx
                continue
            if seen == 0:
                indent(cx, depth + 1)
                cx.out += "if ("
            else:
                cx.out += "} else if ("
            cx.out += &tmp
            cx.out += ".tag == "
            let tgn = to_str(vi - ed.first)
            cx.out += &tgn
            cx.out += ") {\n"
            let base = len(&cx.vars)
            let saved = cx.sbase
            cx.sbase = base
            let ar = cx.variants[vi].arity
            let mut binds = cn.b
            let mut j = 0
            while j < ar:
                if binds >= 0:
                    let bty = variant_ty(&cx, vi, j)
                    let bct = cty(&cx, bty)
                    let bnm = cx.nodes[binds].sidx
                    let ffld = variant_fld(&cx, vi, j)
                    indent(cx, depth + 2)
                    cx.out += &bct
                    cx.out += " v_"
                    emit_name(cx, bnm)
                    cx.out += " = "
                    cx.out += &tmp
                    cx.out += "."
                    emit_name(cx, ffld)
                    cx.out += ";\n"
                    declare(cx, bnm, bty, 0)
                    let bnx = cx.nodes[binds].nx
                    binds = bnx
                j += 1
            if match_case_arity(cx, c) != ar:
                err(cx, cn.line, to_str("this case binds ") + to_str(match_case_arity(cx, c))
                       + to_str(" name(s), but the variant carries ") + to_str(ar))
            emit_stmt(cx, cn.a, depth + 2)
            cx.sbase = saved
            restore(cx, base)
            seen += 1
            c = cn.nx
        if seen < ed.nvar:
            let enm = text(&cx, ed.sidx)
            err(cx, nd.line, to_str("this `match` must cover every variant of `")
                   + enm + to_str("`"))
        if seen > 0:
            cx.out += "} else {\n"
            indent(cx, depth + 2)
            cx.out += "fs_die(\"match: no case for this variant\");\n"
            indent(cx, depth + 1)
            cx.out += "}\n"
    indent(cx, depth)
    cx.out += "}\n"

fn check_main(cx: &mut Cx):
    let mi = add_str(cx, to_str("main"))
    let si = find_sym(cx, mi)
    if si < 0:
        err_full(cx, 1, to_str("0102"), to_str("no `main` function found"),
                    to_str("the program needs an entry point"),
                    to_str("add `fn main():` to the main file"))
        return
    let sym = cx.syms[si]
    if sym.params >= 0:
        err(cx, sym.line, to_str("`main` must not take parameters"))
    if sym.ret != TY_VOID:
        err(cx, sym.line, to_str("`main` must not return a value"))

fn register_one_inst(cx: &mut Cx, name: int):
    let mut i = 0
    while i < len(&cx.syms):
        if cx.syms[i].sidx == name:
            return
        i += 1
    let mut q = 0
    while q < len(&cx.instfn):
        let nd = cx.nodes[cx.instfn[q]]
        if nd.sidx == name:
            push(&mut cx.syms, Sym(nd.sidx, nd.a, nd.b, nd.line, nd.d, -1))
            return
        q += 1

fn register_insts(cx: &mut Cx):
    let mut q = 0
    while q < len(&cx.instfn):
        let nd = cx.nodes[cx.instfn[q]]
        let mut dup = false
        let mut i = 0
        while i < len(&cx.syms):
            if cx.syms[i].sidx == nd.sidx:
                dup = true
            i += 1
        if not dup:
            push(&mut cx.syms, Sym(nd.sidx, nd.a, nd.b, nd.line, nd.d, -1))
        q += 1

fn discover(cx: &mut Cx, prog: int):
    cx.out = to_str("")
    collect_syms(cx, prog)
    check_main(cx)
    if cx.nerr > 0:
        return
    emit_prelude(cx)
    emit_struct_forward(cx)
    emit_arr_types(cx, 0)
    emit_list_types(cx)
    emit_struct_defs(cx)
    emit_globals(cx)
    emit_arr_types(cx, 1)
    emit_list_funcs(cx)
    let mut f = prog
    while f >= 0:
        if cx.nodes[f].d2 < 0:
            emit_fn(cx, f)
        f = cx.nodes[f].nx
    let mut q = 0
    while q < len(&cx.instfn):
        let fi = cx.instfn[q]
        emit_fn(cx, fi)
        q += 1
    cx.out = to_str("")

fn emit_run(cx: &mut Cx, prog: int):
    collect_syms(cx, prog)
    register_insts(cx)
    check_main(cx)
    emit_prelude(cx)
    cx.out += "static const char *const fs_files[] = {\"FunC-generated\", 0};\n\n"
    emit_struct_forward(cx)
    emit_arr_types(cx, 0)
    emit_list_types(cx)
    emit_struct_defs(cx)
    emit_globals(cx)
    emit_arr_types(cx, 1)
    emit_list_funcs(cx)
    let mut f = prog
    while f >= 0:
        if cx.nodes[f].d2 < 0:
            emit_proto(cx, f)
        f = cx.nodes[f].nx
    let mut q = 0
    while q < len(&cx.instfn):
        let fnidx = cx.instfn[q]
        emit_proto(cx, fnidx)
        q += 1
    f = prog
    while f >= 0:
        if cx.nodes[f].d2 < 0:
            emit_fn(cx, f)
        f = cx.nodes[f].nx
    q = 0
    while q < len(&cx.instfn):
        let fi2 = cx.instfn[q]
        emit_fn(cx, fi2)
        q += 1
    cx.out += "\nint main(void) {\n"
    cx.out += "    w_init(512, 20000, 64, 10, 16, fs_files);\n"
    let mut pi = 0
    while pi < len(&cx.permits):
        let kind = cx.permits[pi]
        if kind == 0 or kind == 1:
            let pidx = cx.permpaths[pi]
            let path = text(cx, pidx)
            cx.out += "    w_allow("
            emit_int(cx, kind)
            cx.out += ", \""
            c_escape(cx, &path)
            cx.out += "\");\n"
        pi += 1
    if len(&cx.globals) > 0:
        cx.out += "    cf_init_globals();\n"
    cx.out += "    f_main();\n    w_flush();\n    w_leakcheck();\n    return 0;\n}\n"


const MD_READ = 0
const MD_MOVE = 1
const MD_BREF = 2
const MD_MREF = 3
const MD_WRITE = 4

struct VSt:
    sidx: int
    ty: int
    copy: int
    moved: int
    sb: int
    mb: int
    lvi: int
    lm: int
    ml: int
    unin: int
    dl: int

struct Loan:
    vi: int
    ismut: int
    depth: int
    ll: int
    hn: int
    dead: int

struct UCnt:
    sidx: int
    n: int

struct Bcx:
    v: list[VSt]
    scopes: list[int]
    loans: list[Loan]
    depth: int
    uses: list[UCnt]
    fend: int

fn bc_new_b() -> Bcx:
    return Bcx(list[VSt](), list[int](), list[Loan](), 0, list[UCnt](), 1000000)

fn bc_find_var(b: &Bcx, sidx: int) -> int:
    let mut i = len(&b.v) - 1
    while i >= 0:
        if b.v[i].sidx == sidx:
            return i
        i -= 1
    return -1

fn bc_copy_of_ty(cx: &Cx, t: int) -> int:
    if is_ref(t):
        return 1
    if t == TY_STR or is_list(t):
        return 0
    if is_arr(t):
        let el = arr_elem(cx, t)
        return bc_copy_of_ty(cx, el)
    if is_struct(t):
        let si = struct_index(t)
        if si >= 0 and si < len(&cx.structs):
            let mut f = cx.structs[si].fields
            let mut ok = 1
            while f >= 0:
                let ft = cx.nodes[f].a
                if bc_copy_of_ty(cx, ft) == 0:
                    ok = 0
                f = cx.nodes[f].nx
            return ok
        return 1
    return 1

fn bc_data_has_ref(cx: &Cx, t: int) -> bool:
    if is_ref(t):
        return false
    if is_list(t):
        let el = list_elem(t)
        if is_ref(el):
            return true
        return bc_data_has_ref(cx, el)
    if is_arr(t):
        let el2 = arr_elem(cx, t)
        if is_ref(el2):
            return true
        return bc_data_has_ref(cx, el2)
    return false

fn bc_sym_find(cx: &Cx, sidx: int) -> int:
    let mut i = 0
    while i < len(&cx.syms):
        if cx.syms[i].sidx == sidx:
            return i
        i += 1
    return -1

fn bc_builtin_ret(cx: &Cx, sidx: int) -> int:
    let nm = text(cx, sidx)
    if nm == "to_str" or nm == "substr" or nm == "char_at" or nm == "read_file":
        return TY_STR
    if nm == "len" or nm == "abs" or nm == "min" or nm == "max" or nm == "to_int":
        return TY_INT
    if nm == "print" or nm == "assert" or nm == "write_file" or nm == "clear" or nm == "push":
        return TY_VOID
    return TY_ERR

fn bc_is_borrower(cx: &Cx, sidx: int) -> bool:
    let nm = text(cx, sidx)
    if nm == "print" or nm == "len" or nm == "abs" or nm == "min" or nm == "max":
        return true
    if nm == "to_int" or nm == "substr" or nm == "char_at" or nm == "to_str":
        return true
    if nm == "assert" or nm == "write_file" or nm == "read_file" or nm == "clone":
        return true
    return false

fn bc_ty_of(cx: &Cx, b: &Bcx, n: int) -> int:
    if n < 0:
        return TY_ERR
    let nd = cx.nodes[n]
    if nd.k == NK_INTLIT:
        return TY_INT
    if nd.k == NK_FLOATLIT:
        return TY_FLOAT
    if nd.k == NK_BOOL:
        return TY_BOOL
    if nd.k == NK_STRLIT:
        return mkref(TY_STR, 0)
    if nd.k == NK_NAME:
        let vi = bc_find_var(b, nd.sidx)
        if vi >= 0:
            return b.v[vi].ty
        let gi = global_find(cx, nd.sidx)
        if gi >= 0:
            return cx.globals[gi].ty
        if const_find(cx, nd.sidx) >= 0:
            return TY_INT
        return TY_ERR
    if nd.k == NK_DEREF:
        let dt2 = bc_ty_of(cx, b, nd.a)
        if is_ref(dt2):
            return ref_inner(dt2)
        return TY_ERR
    if nd.k == NK_ADDR:
        let it = bc_ty_of(cx, b, nd.a)
        if is_ref(it):
            return mkref(ref_inner(it), nd.b)
        return mkref(it, nd.b)
    if nd.k == NK_INDEX:
        let bt = deref_ty(bc_ty_of(cx, b, nd.a))
        if is_list(bt):
            return list_elem(bt)
        if is_arr(bt):
            return arr_elem(cx, bt)
        return TY_ERR
    if nd.k == NK_FIELD:
        let bt2 = deref_ty(bc_ty_of(cx, b, nd.a))
        if is_struct(bt2):
            let si = struct_index(bt2)
            let fi = field_at(cx, si, nd.sidx)
            if fi >= 0:
                return cx.nodes[fi].a
        return TY_ERR
    if nd.k == NK_STRUCTLIT:
        let si2 = struct_find(cx, nd.sidx)
        if si2 >= 0:
            return TY_STRUCT_BASE + si2
        return TY_ERR
    if nd.k == NK_LISTLIT:
        return mklst(nd.a)
    if nd.k == NK_CALL:
        let br = bc_builtin_ret(cx, nd.sidx)
        if br != TY_ERR:
            return br
        let si3 = bc_sym_find(cx, nd.sidx)
        if si3 >= 0:
            return cx.syms[si3].ret
        return TY_ERR
    if nd.k == NK_BIN:
        let l = deref_ty(bc_ty_of(cx, b, nd.b))
        if nd.a == OP_PLUS and l == TY_STR:
            return TY_STR
        if l == TY_FLOAT:
            return TY_FLOAT
        return TY_INT
    if nd.k == NK_UN:
        return deref_ty(bc_ty_of(cx, b, nd.b))
    return TY_ERR

fn bc_is_copy_val(cx: &Cx, b: &Bcx, n: int) -> bool:
    let t = bc_ty_of(cx, b, n)
    return bc_copy_of_ty(cx, t) == 1

fn bc_root_var(cx: &Cx, b: &Bcx, n: int) -> int:
    let mut i = n
    while i >= 0:
        let nd = cx.nodes[i]
        if nd.k == NK_NAME:
            return bc_find_var(b, nd.sidx)
        if nd.k == NK_FIELD or nd.k == NK_INDEX or nd.k == NK_ADDR:
            i = nd.a
        else:
            return -1
    return -1

fn bc_release_one(b: &mut Bcx, ln: Loan):
    if ln.vi >= 0 and ln.vi < len(&b.v):
        if ln.ismut == 1:
            b.v[ln.vi].mb = 0
        elif b.v[ln.vi].sb > 0:
            b.v[ln.vi].sb -= 1

fn bc_drop_stmt_loans(b: &mut Bcx):
    let mut keep = list[Loan]()
    let mut i = 0
    while i < len(&b.loans):
        let ln = b.loans[i]
        if ln.depth == -2:
            pass
        elif ln.depth < 0:
            bc_release_one(b, ln)
        else:
            push(&mut keep, ln)
        i += 1
    b.loans = keep

fn bc_drop_scope_loans(b: &mut Bcx, depth: int):
    let mut keep = list[Loan]()
    let mut i = 0
    while i < len(&b.loans):
        let ln = b.loans[i]
        if ln.depth == depth:
            bc_release_one(b, ln)
        else:
            push(&mut keep, ln)
        i += 1
    b.loans = keep

fn bc_open_scope(b: &mut Bcx):
    let k = len(&b.v)
    push(&mut b.scopes, k)
    b.depth += 1

fn bc_close_scope(b: &mut Bcx):
    let d = b.depth
    bc_drop_scope_loans(b, d)
    let li = len(&b.scopes) - 1
    let k = b.scopes[li]
    while len(&b.v) > k:
        pop(&mut b.v)
    pop(&mut b.scopes)
    b.depth -= 1

fn bc_add_var_at(cx: &Cx, b: &mut Bcx, sidx: int, t: int, dl: int):
    let c = bc_copy_of_ty(cx, t)
    push(&mut b.v, VSt(sidx, t, c, 0, 0, 0, -1, 0, 0, 0, dl))

fn bc_add_var(cx: &Cx, b: &mut Bcx, sidx: int, t: int):
    let c = bc_copy_of_ty(cx, t)
    push(&mut b.v, VSt(sidx, t, c, 0, 0, 0, -1, 0, 0, 0, -1))

fn bc_loan_active(b: &Bcx, lvi: int, lm: int) -> bool:
    let mut i = len(&b.loans) - 1
    while i >= 0:
        let ln = b.loans[i]
        if ln.vi == lvi and ln.ismut == lm and ln.depth != -2:
            return true
        i -= 1
    return false

fn bc_release_by(b: &mut Bcx, lvi: int, lm: int):
    let mut i = len(&b.loans) - 1
    while i >= 0:
        let ln = b.loans[i]
        if ln.vi == lvi and ln.ismut == lm and ln.depth != -2:
            bc_release_one(b, ln)
            b.loans[i].depth = -2
            return
        i -= 1

fn bc_err_moved(cx: &mut Cx, st: VSt, line: int):
    let nm = text(&cx, st.sidx)
    let nl0 = len(&nm)
    if st.moved == 2:
        let mut m2 = to_str("use of possibly-moved value: `") + clone(&nm) + to_str("`")
        let ac2 = dg_last_col(&cx.src, line, &nm)
        let nm5 = text(&cx, st.sidx)
        err_span(cx, line, to_str("0201"), m2, ac2, nl0,
                    to_str("value used here, but it was moved on some path"),
                    to_str("clone the value before moving it, or restructure so every path agrees"))
        if st.ml > 0:
            let mc2 = dg_arg_col(&cx.src, st.ml, &nm5)
            let mut nt2 = to_str("value moved here")
            diag_note(cx, st.ml, mc2, nl0, nt2)
        return
    let mut msg = to_str("use of moved value: `") + clone(&nm) + to_str("`")
    let ac = dg_last_col(&cx.src, line, &nm)
    let nl = len(&nm)
    let mut hl = to_str("borrow it instead (`&") + clone(&nm) + to_str("`), or duplicate it with `clone(&")
    hl += nm + to_str(")`")
    err_span(cx, line, to_str("0201"), msg, ac, nl, to_str("value used here after move"), hl)
    if st.ml > 0:
        let mc = dg_arg_col(&cx.src, st.ml, &nm)
        let mut nt = to_str("value moved here")
        diag_note(cx, st.ml, mc, nl, nt)
    let mut dl = st.dl
    if dl <= 0:
        dl = dg_let_line(&cx.src, &nm, st.ml)
    if dl > 0:
        let dtx = dg_line_text(&cx.src, dl)
        let mut dc = dg_find_id(&dtx, &nm) + 1
        if dc <= 0:
            dc = dg_name_col(&cx.src, dl, &nm)
        let mut nt2 = to_str("move occurs because `") + clone(&nm) + to_str("` has type `")
        nt2 += ty_name(&cx, st.ty) + to_str("`, which owns its data and is not `Copy`")
        diag_note(cx, dl, dc, nl, nt2)

fn bc_err_uninit(cx: &mut Cx, st: VSt, line: int):
    let nm = text(&cx, st.sidx)
    let nl = len(&nm)
    let mut msg = to_str("used binding `") + clone(&nm) + to_str("` is possibly uninitialized")
    let ac = dg_last_col(&cx.src, line, &nm)
    let mut lab = to_str("`") + clone(&nm) + to_str("` is not initialized on every path to here")
    let mut hl = to_str("assign `") + clone(&nm) + to_str("` in every branch before using it")
    let mut nnote = to_str("declared here")
    if st.unin == 1:
        msg = to_str("used binding `") + clone(&nm) + to_str("` isn't initialized")
        lab = to_str("`") + clone(&nm) + to_str("` used here but it isn't initialized")
        hl = to_str("give it a value before using it, e.g. `let ") + clone(&nm) + to_str(" = ...`")
        nnote = to_str("variable `") + nm + to_str("` declared here without a value")
    err_span(cx, line, to_str("0202"), msg, ac, nl, lab, hl)
    let nm2 = text(&cx, st.sidx)
    let dl = dg_let_line(&cx.src, &nm2, line)
    if dl > 0:
        let dc = dg_name_col(&cx.src, dl, &nm2)
        let mut nt = clone(&nnote)
        diag_note(cx, dl, dc, nl, nt)

fn bc_err_conflict(cx: &mut Cx, b: &mut Bcx, vi: int, nm: str, line: int, kind: int):
    let mut i = len(&b.loans) - 1
    let mut lix = -1
    while i >= 0 and lix < 0:
        let ln3 = b.loans[i]
        if ln3.vi == vi and ln3.depth != -2 and ln3.ll <= line and ln3.dead == 0:
            if kind != 0 or ln3.ismut == 1:
                lix = i
        i -= 1
    let mut prevm = 1
    if lix >= 0:
        prevm = b.loans[lix].ismut
    let mut msg = to_str("cannot borrow `") + clone(&nm) + to_str("` as ")
    if kind == 3:
        msg = to_str("cannot move out of `") + clone(&nm) + to_str("` because it is borrowed")
    elif kind == 0:
        msg += to_str("immutable because it is also borrowed as mutable")
    elif prevm == 0:
        msg += to_str("mutable because it is also borrowed as immutable")
    else:
        msg += to_str("mutable more than once at a time")
    let mut nd2 = to_str("&") + clone(&nm)
    let mut lab = to_str("immutable borrow occurs here")
    if kind == 3:
        nd2 = clone(&nm)
        lab = to_str("move out of `") + clone(&nm) + to_str("` occurs here")
    elif kind != 0:
        nd2 = to_str("&mut ") + clone(&nm)
        lab = to_str("mutable borrow occurs here")
    let mut hy = to_str("the borrowed handle")
    let mut help = to_str("")
    let mut hline = -1
    if lix >= 0:
        let hn = b.loans[lix].hn
        if hn >= 0:
            let hnm = text(&cx, hn)
            hy = clone(&hnm)
            hline = dg_use_after(&cx, &hnm, line, b.fend)
        if hn >= 0:
            help = to_str("finish using `") + clone(&hy) + to_str("` before touching `") + clone(&nm)
            help += to_str("` again, or `clone` the data instead of borrowing it")
        else:
            help = to_str("do not use `") + clone(&nm)
            help += to_str("` while it is borrowed by another argument of the same call")
    let mut tx = dg_line_text(&cx.src, line)
    let mut np = -1
    if dg_find(&tx, &nd2) < 0:
        let hp = to_str("(") + clone(&hy) + to_str(")")
        let hp2 = dg_find(&tx, &hp)
        if hp2 >= 0:
            np = hp2 + 2
    let mut msg2 = clone(&msg)
    if np >= 0:
        err_span(cx, line, to_str("0301"), msg2, np, len(&hy), clone(&lab), clone(&help))
    else:
        err_needle(cx, line, to_str("0301"), msg2, &nd2, lab, help)
    if lix >= 0:
        if kind == 3:
            b.loans[lix].dead = 0 - line
        else:
            b.loans[lix].dead = line
        let l1 = b.loans[lix].ll
        let mut m1 = to_str("&") + clone(&nm)
        let mut nt = to_str("immutable borrow of `") + clone(&nm) + to_str("` occurs here")
        if prevm == 1:
            m1 = to_str("&mut ") + clone(&nm)
            nt = to_str("mutable borrow of `") + clone(&nm) + to_str("` occurs here")
        let mut nc = dg_find_col(&cx.src, l1, &m1)
        let mut nl9 = len(&m1)
        if nc > 0:
            let ltx9 = dg_line_text(&cx.src, l1)
            let mut e9 = nc - 1 + nl9
            let mut go9 = true
            while go9 and e9 < len(&ltx9):
                if is_postfix_ch(&ltx9, e9) == true:
                    e9 += 1
                else:
                    go9 = false
            nl9 = e9 - (nc - 1)
        diag_note(cx, l1, nc, nl9, nt)
        if hline > 0:
            let htx = dg_line_text(&cx.src, hline)
            let mut hc = dg_find_id(&htx, &hy) + 1
            if hc <= 0:
                hc = dg_arg_col(&cx.src, hline, &hy)
            let mut nt2 = to_str("the borrow is later used here, through `") + hy + to_str("`")
            diag_note(cx, hline, hc, len(&hy), nt2)

fn dg_use_after(cx: &Cx, name: &str, from: int, lim: int) -> int:
    let mut ln = from + 1
    let mut best = -1
    while ln <= lim:
        let tx = dg_line_text(&cx.src, ln)
        if len(&tx) > 0:
            let c = dg_find_id(&tx, name)
            if c >= 0:
                best = ln
        ln += 1
    return best

fn bc_dead_use(cx: &mut Cx, b: &mut Bcx, li: int, hv: int, n: int):
    let ln3 = b.loans[li]
    if ln3.vi < 0 or ln3.vi >= len(&b.v):
        return
    let owner = text(&cx, b.v[ln3.vi].sidx)
    let line = cx.nodes[n].line
    let mut msg = to_str("cannot borrow `") + clone(&owner) + to_str("` as mutable more than once at a time")
    let mut nd2 = to_str("&mut ") + clone(&owner)
    let hn2 = text(&cx, b.v[hv].sidx)
    let hc = dg_arg_col(&cx.src, line, &hn2)
    let mut i2 = len(&b.loans) - 1
    let mut ci = -1
    while i2 >= 0:
        let lz = b.loans[i2]
        if i2 != li and lz.vi == ln3.vi and lz.ismut == 0 and lz.dead == 0 and lz.depth != -2:
            ci = i2
            break
        i2 -= 1
    if ci >= 0:
        let sl = b.loans[ci].ll
        let shn = b.loans[ci].hn
        let mut hh = to_str("")
        let mut hl = -1
        if shn >= 0:
            hh = text(&cx, shn)
            hl = dg_arg_line(&cx.src, &hh, sl)
        let mut msg0 = to_str("cannot borrow `") + clone(&owner) + to_str("` as mutable because it is also borrowed as immutable")
        let mut help0 = to_str("")
        if hl > 0:
            help0 = to_str("finish using `") + clone(&hh) + to_str("` before touching `") + clone(&owner)
            help0 += to_str("` again, or `clone` the data instead of borrowing it")
        err_span(cx, line, to_str("0301"), msg0, hc, len(&hn2),
                    to_str("mutable borrow occurs here"), help0)
        let m1 = to_str("&") + clone(&owner)
        let nc = dg_find_col(&cx.src, sl, &m1)
        let mut nt = to_str("immutable borrow of `") + clone(&owner) + to_str("` occurs here")
        diag_note(cx, sl, nc, len(&m1), nt)
        if hl > 0:
            let hc2 = dg_arg_col(&cx.src, hl, &hh)
            let mut nt2 = to_str("the borrow is later used here, through `") + clone(&hh) + to_str("`")
            diag_note(cx, hl, hc2, len(&hh), nt2)
        return
    let mut help = to_str("do not use `") + clone(&owner) + to_str("` while it is borrowed by another argument of the same call")
    err_span(cx, line, to_str("0301"), msg, hc, len(&hn2),
                to_str("mutable borrow occurs here"), help)
    let l1 = ln3.ll
    let m1 = to_str("&mut ") + clone(&owner)
    let nc = dg_find_col(&cx.src, l1, &m1)
    let mut nt = to_str("mutable borrow of `") + owner + to_str("` occurs here")
    diag_note(cx, l1, nc, len(&m1), nt)

fn bc_touch(cx: &mut Cx, b: &mut Bcx, vi: int, n: int, mode: int):
    if vi < 0 or vi >= len(&b.v):
        return
    let st = b.v[vi]
    if st.lvi >= 0 and st.lvi < len(&b.loans) and mode == MD_READ:
        if b.loans[st.lvi].dead > 0:
            bc_dead_use(cx, b, st.lvi, vi, n)
    if st.lvi >= 0:
        if bc_uc_take(b, st.sidx):
            if bc_loan_active(b, st.lvi, st.lm):
                bc_release_by(b, st.lvi, st.lm)
    let nm = text(&cx, st.sidx)
    let line = cx.nodes[n].line
    if st.unin != 0:
        if mode == MD_WRITE:
            b.v[vi].unin = 0
        else:
            bc_err_uninit(cx, st, line)
            return
    if st.moved != 0:
        if mode == MD_WRITE:
            b.v[vi].moved = 0
            b.v[vi].ml = -1
        else:
            bc_err_moved(cx, st, line)
            return
    if mode == MD_MOVE:
        if st.mb == 1 or st.sb > 0:
            bc_err_conflict(cx, b, vi, clone(&nm), line, 3)
        elif st.copy == 0:
            b.v[vi].moved = 1
            b.v[vi].ml = line
        return
    if mode == MD_WRITE:
        if st.mb == 1 or st.sb > 0:
            err_code(cx, line, to_str("0301"),
                        to_str("cannot assign to `") + nm + to_str("` because it is borrowed"))
        return
    if mode == MD_BREF:
        if st.mb == 1:
            bc_err_conflict(cx, b, vi, clone(&nm), line, 0)
        b.v[vi].sb += 1
        push(&mut b.loans, Loan(vi, 0, -1, line, -1, 0))
        return
    if mode == MD_MREF:
        if st.mb == 1:
            bc_err_conflict(cx, b, vi, clone(&nm), line, 1)
        elif st.sb > 0:
            bc_err_conflict(cx, b, vi, clone(&nm), line, 2)
        b.v[vi].mb = 1
        push(&mut b.loans, Loan(vi, 1, -1, line, -1, 0))
        return
    if st.mb == 1:
        err_code(cx, line, to_str("0301"),
                    to_str("cannot read `") + nm + to_str("` while it is borrowed as mutable"))

fn bc_use_expr(cx: &mut Cx, b: &mut Bcx, n: int, mode: int):
    if n < 0:
        return
    let nd = cx.nodes[n]
    if nd.k == NK_NAME:
        let vi = bc_find_var(b, nd.sidx)
        if vi < 0:
            let gi = global_find(cx, nd.sidx)
            if gi >= 0:
                bc_use_global(cx, gi, n, mode)
            return
        bc_touch(cx, b, vi, n, mode)
        return
    if nd.k == NK_DEREF:
        let dt = bc_ty_of(cx, b, nd.a)
        let rv = bc_root_var(cx, b, nd.a)
        if rv >= 0:
            if mode == MD_WRITE:
                bc_touch(cx, b, rv, n, MD_WRITE)
            else:
                bc_touch(cx, b, rv, n, MD_READ)
        bc_use_expr(cx, b, nd.a, MD_READ)
        return
    if nd.k == NK_ADDR:
        if bc_is_place(cx, nd.a) == 0:
            let ln = cx.nodes[n].line
            err_at(cx, ln, to_str("0301"), to_str("cannot borrow a temporary value"), 2,
                      to_str("this value would be dropped immediately, leaving a dangling reference"),
                      to_str("store it in a variable first: `let tmp = ...` then borrow `&tmp`"))
            return
        let rv = bc_root_var(cx, b, nd.a)
        if rv >= 0:
            if nd.b == 1:
                bc_touch(cx, b, rv, n, MD_MREF)
            else:
                bc_touch(cx, b, rv, n, MD_BREF)
            return
        bc_use_expr(cx, b, nd.a, MD_READ)
        return
    if nd.k == NK_FIELD or nd.k == NK_INDEX:
        if mode == MD_MOVE:
            let vt = bc_ty_of(cx, b, n)
            if bc_copy_of_ty(cx, vt) == 0:
                let ln2 = cx.nodes[n].line
                let tn = ty_name(&cx, vt)
                let rvw = bc_root_var(cx, b, n)
                let mut path = to_str("?")
                if rvw >= 0:
                    let rn = text(&cx, b.v[rvw].sidx)
                    if nd.k == NK_FIELD:
                        path = rn + to_str(".") + text(&cx, nd.sidx)
                    else:
                        let ix = nd.b
                        if ix >= 0:
                            if cx.nodes[ix].k == NK_INTLIT:
                                path = rn + to_str("[") + to_str(cx.nodes[ix].a) + to_str("]")
                            else:
                                path = rn + to_str("[...]")
                        else:
                            path = rn
                let mut helpt = to_str("borrow it with `&") + clone(&path)
                helpt += to_str("`, or duplicate it with `clone(&") + path + to_str(")`")
                let helpt2 = clone(&helpt)
                if nd.k == NK_FIELD:
                    err_full(cx, ln2, to_str("0203"),
                                to_str("cannot move out of a field: `") + clone(&path) + to_str("` has type `")
                                + tn + to_str("`, which owns heap data"),
                                to_str("move occurs here, but the owner is still using the data"), helpt2)
                else:
                    err_full(cx, ln2, to_str("0203"),
                                to_str("cannot move out of an indexed element: `") + clone(&path)
                                + to_str("` has type `") + tn + to_str("`, which owns heap data"),
                                to_str("move occurs here, but the owner is still using the data"), helpt)
                return
        let rv2 = bc_root_var(cx, b, n)
        if rv2 >= 0:
            if mode == MD_WRITE:
                bc_touch(cx, b, rv2, n, MD_WRITE)
            elif mode == MD_MREF:
                bc_touch(cx, b, rv2, n, MD_MREF)
            else:
                bc_touch(cx, b, rv2, n, MD_READ)
        if nd.k == NK_INDEX:
            bc_use_expr(cx, b, nd.b, MD_READ)
            bc_use_expr(cx, b, nd.a, MD_READ)
        else:
            bc_use_expr(cx, b, nd.a, MD_READ)
        return
    if nd.k == NK_BIN:
        bc_use_expr(cx, b, nd.b, MD_READ)
        bc_use_expr(cx, b, nd.c, MD_READ)
        return
    if nd.k == NK_UN:
        bc_use_expr(cx, b, nd.b, MD_READ)
        return
    if nd.k == NK_STRUCTLIT or nd.k == NK_ARRLIT:
        let mut a0 = nd.a
        while a0 >= 0:
            let mut m0 = MD_READ
            if not bc_is_copy_val(cx, b, a0):
                m0 = MD_MOVE
            bc_use_expr(cx, b, a0, m0)
            a0 = cx.nodes[a0].nx
        return
    if nd.k == NK_CALL:
        let mark = len(&b.loans)
        let borrower = bc_is_borrower(cx, nd.sidx)
        let nm = text(&cx, nd.sidx)
        if nm == "push":
            let h0 = nd.a
            let a0b = h0
            if a0b >= 0:
                let implicit = cx.nodes[a0b].k == NK_ADDR and cx.nodes[a0b].d == 1
                let a1x = cx.nodes[a0b].nx
                if implicit and a1x >= 0:
                    bc_use_expr(cx, b, a1x, MD_MOVE)
                    bc_use_expr(cx, b, a0b, MD_MREF)
                    bc_drop_loans_from(b, mark)
                    return
                bc_use_expr(cx, b, a0b, MD_MREF)
                let a1 = cx.nodes[a0b].nx
                if a1 >= 0:
                    let vt = bc_ty_of(cx, b, a1)
                    let mut et5 = TY_ERR
                    let ht = bc_ty_of(cx, b, a0b)
                    if is_list(deref_ty(ht)):
                        et5 = list_elem(deref_ty(ht))
                    if is_ref(vt) and is_ref(et5):
                        let an1 = cx.nodes[a1]
                        let ln3 = an1.line
                        err_code(cx, ln3, to_str("0101"),
                                    to_str("references cannot be stored inside structs, arrays or lists"))
                    bc_use_expr(cx, b, a1, MD_MOVE)
            bc_drop_loans_from(b, mark)
            return
        if nm == "pop" or nm == "clear":
            bc_use_expr(cx, b, nd.a, MD_MREF)
            bc_drop_loans_from(b, mark)
            return
        if borrower:
            let ba = nd.a
            let mut bb = ba
            while bb >= 0:
                bc_use_expr(cx, b, bb, MD_READ)
                bb = cx.nodes[bb].nx
            bc_drop_loans_from(b, mark)
            return
        let si = bc_sym_find(cx, nd.sidx)
        let mut p = -1
        if si >= 0:
            p = cx.syms[si].params
        let ca = nd.a
        let mut ai = ca
        while ai >= 0:
            let mut m = MD_READ
            if p >= 0:
                let pt = cx.nodes[p].a
                let at = bc_ty_of(cx, b, ai)
                if at != pt and at != TY_ERR and pt != TY_ERR:
                    m = MD_MOVE
                elif bc_copy_of_ty(cx, pt) == 0 and not bc_is_copy_val(cx, b, ai):
                    m = MD_MOVE
                p = cx.nodes[p].nx
            bc_use_expr(cx, b, ai, m)
            ai = cx.nodes[ai].nx
        bc_drop_loans_from(b, mark)
        return

fn bc_drop_loans_from(b: &mut Bcx, mark: int):
    let mut i = len(&b.loans) - 1
    while i >= mark:
        let ln = b.loans[i]
        if ln.depth != -2:
            bc_release_one(b, ln)
            b.loans[i].depth = -2
        i -= 1

fn bc_is_place(cx: &Cx, n: int) -> int:
    if n < 0:
        return 0
    let nd = cx.nodes[n]
    if nd.k == NK_NAME:
        return 1
    if nd.k == NK_DEREF:
        return 1
    if nd.k == NK_FIELD or nd.k == NK_INDEX:
        return bc_is_place(cx, nd.a)
    return 0

fn bc_ret_check(cx: &mut Cx, b: &mut Bcx, n: int):
    let nd = cx.nodes[n]
    if nd.a >= 0:
        let e = cx.nodes[nd.a]
        if e.k == NK_ADDR:
            let rv = bc_root_var(cx, b, e.a)
            if rv >= 0:
                let inner = cx.nodes[e.a]
                if inner.k == NK_NAME:
                    let st = b.v[rv]
                    if not is_ref(st.ty):
                        let nm = text(&cx, inner.sidx)
                        let fnm = dg_fn_name(&cx.src, nd.line)
                        let amp = to_str("&")
                        let ac2 = dg_find_col(&cx.src, nd.line, &amp)
                        let alen = len(&nm) + 1
                        let mut h = to_str("return an owned value instead (e.g. `clone(&") + clone(&nm)
                        h += to_str(")`), or return a reference derived from a reference parameter")
                        let msg4 = to_str("cannot return a reference to local variable `") + clone(&nm) + to_str("`")
                        err_span(cx, nd.line, to_str("0302"), msg4, ac2, alen,
                                    to_str("returns a reference to data owned by the current function"), h)
                        let dl3 = dg_let_line(&cx.src, &nm, nd.line)
                        if dl3 > 0:
                            let dc3 = dg_name_col(&cx.src, dl3, &nm)
                            let mut nt4 = to_str("`") + clone(&nm) + to_str("` is declared here and is dropped when `")
                            nt4 += fnm + to_str("` returns, leaving the reference dangling")
                            diag_note(cx, dl3, dc3, len(&nm), nt4)
                        return
        bc_use_expr(cx, b, nd.a, MD_MOVE)

fn bc_snap_v(b: &mut Bcx) -> list[VSt]:
    let mut out = list[VSt]()
    let mut i = 0
    while i < len(&b.v):
        push(&mut out, b.v[i])
        i += 1
    return out

fn bc_snap_l(b: &mut Bcx) -> list[Loan]:
    let mut out = list[Loan]()
    let mut i = 0
    while i < len(&b.loans):
        push(&mut out, b.loans[i])
        i += 1
    return out

fn bc_exits(cx: &Cx, head: int) -> bool:
    let mut i = head
    let mut last = -1
    while i >= 0:
        last = i
        i = cx.nodes[i].nx
    if last < 0:
        return false
    let k = cx.nodes[last].k
    if k == NK_RET or k == NK_BREAK or k == NK_CONTINUE:
        return true
    return false

fn bc_acc_new(n: int) -> list[int]:
    let mut out = list[int]()
    let mut i = 0
    while i < n:
        push(&mut out, 0)
        i += 1
    return out

fn bc_acc_merge(acc: &mut list[int], v: &list[VSt]):
    let mut i = 0
    while i < len(v):
        if i < len(acc):
            let mut f0 = 0
            if v[i].moved != 0:
                f0 += 1
            if v[i].unin != 0:
                f0 += 2
            if f0 > acc[i]:
                acc[i] = f0
        i += 1

fn bc_acc_merge_unin(acc: &mut list[int], v: &list[VSt]):
    let mut i = 0
    while i < len(v):
        if i < len(acc):
            if v[i].unin != 0:
                if acc[i] < 2:
                    acc[i] = 2
        i += 1

fn bc_acc_apply(acc: &list[int], b: &mut Bcx):
    let mut i = 0
    while i < len(acc):
        if i < len(&b.v):
            if acc[i] % 2 == 1:
                b.v[i].moved = 2
            if (acc[i] / 2) % 2 == 1:
                b.v[i].unin = 2
        i += 1

fn bc_loop_body(cx: &mut Cx, b: &mut Bcx, head: int):
    let sv = clone(&b.v)
    let sl = clone(&b.loans)
    let sd = len(&cx.diags)
    let sn = cx.nerr
    bc_body(cx, b, head)
    let aft = clone(&b.v)
    while len(&cx.diags) > sd:
        pop(&mut cx.diags)
    cx.nerr = sn
    b.v = sv
    b.loans = sl
    let mut i = 0
    while i < len(&b.v) and i < len(&aft):
        if aft[i].moved == 1:
            b.v[i].moved = 2
            b.v[i].ml = aft[i].ml
        i += 1
    bc_body(cx, b, head)

fn bc_body(cx: &mut Cx, b: &mut Bcx, head: int):
    bc_open_scope(b)
    let mut i = head
    while i >= 0:
        let nd = cx.nodes[i]
        if nd.k == NK_LET:
            let mut t = nd.a
            if t <= TY_VOID or t == TY_ERR:
                t = bc_ty_of(cx, b, nd.b)
            if bc_data_has_ref(cx, t):
                err_code(cx, nd.line, to_str("0101"),
                            to_str("references cannot be stored inside structs, arrays or lists"))
            bc_add_var_at(cx, b, nd.sidx, t, nd.line)
            if nd.d == 1:
                b.v[len(&b.v) - 1].unin = 1
            if nd.b >= 0:
                let ini = cx.nodes[nd.b]
                let bound = ini.k == NK_ADDR
                bc_use_expr(cx, b, nd.b, MD_MOVE)
                if bound:
                    if len(&b.loans) > 0:
                        let d2 = b.depth
                        let li2 = len(&b.loans) - 1
                        b.loans[li2].depth = d2
                        let vi2 = len(&b.v) - 1
                        b.loans[li2].hn = nd.sidx
                        let lv = b.loans[li2].vi
                        let lm2 = b.loans[li2].ismut
                        if vi2 >= 0:
                            b.v[vi2].lvi = lv
                            b.v[vi2].lm = lm2
        elif nd.k == NK_ASSIGN:
            if nd.a == OP_ASSIGN:
                bc_use_expr(cx, b, nd.c, MD_MOVE)
                bc_use_expr(cx, b, nd.b, MD_WRITE)
            else:
                bc_use_expr(cx, b, nd.c, MD_READ)
                bc_use_expr(cx, b, nd.b, MD_READ)
        elif nd.k == NK_IF:
            bc_use_expr(cx, b, nd.a, MD_READ)
            bc_drop_stmt_loans(b)
            let base_v = bc_snap_v(b)
            let base_l = bc_snap_l(b)
            let nv = len(&b.v)
            let mut acc = bc_acc_new(nv)
            bc_acc_merge_unin(&mut acc, &b.v)
            bc_body(cx, b, nd.b)
            if not bc_exits(cx, nd.b):
                bc_acc_merge(&mut acc, &b.v)
            let mut alt = nd.c
            while alt >= 0:
                let an = cx.nodes[alt]
                let rv = bc_snap_v(b)
                let rl = bc_snap_l(b)
                b.v = rv
                b.loans = rl
                bc_use_expr(cx, b, an.a, MD_READ)
                bc_drop_stmt_loans(b)
                bc_body(cx, b, an.b)
                if not bc_exits(cx, an.b):
                    bc_acc_merge(&mut acc, &b.v)
                alt = an.c
            b.v = base_v
            b.loans = base_l
            bc_acc_apply(&acc, b)
        elif nd.k == NK_MATCH:
            bc_use_expr(cx, b, nd.a, MD_READ)
            bc_drop_stmt_loans(b)
            let mt = bc_ty_of(cx, b, nd.a)
            let ei = enum_of_ty(cx, mt)
            let mut c = nd.b
            while c >= 0:
                let cn = cx.nodes[c]
                if ei >= 0:
                    let ed = cx.enums[ei]
                    let vi = variant_find(cx, ed.sidx, cn.sidx)
                    if vi >= 0:
                        bc_open_scope(b)
                        let ar = cx.variants[vi].arity
                        let mut binds = cn.b
                        let mut j = 0
                        while j < ar:
                            if binds >= 0:
                                let bn = cx.nodes[binds].sidx
                                let bt = variant_ty(cx, vi, j)
                                let bnx = cx.nodes[binds].nx
                                bc_add_var(cx, b, bn, bt)
                                binds = bnx
                            j += 1
                        bc_body(cx, b, cn.a)
                        bc_close_scope(b)
                c = cn.nx
        elif nd.k == NK_WHILE:
            bc_use_expr(cx, b, nd.a, MD_READ)
            bc_drop_stmt_loans(b)
            bc_loop_body(cx, b, nd.b)
        elif nd.k == NK_FOR:
            bc_use_expr(cx, b, nd.a, MD_READ)
            bc_use_expr(cx, b, nd.b, MD_READ)
            bc_drop_stmt_loans(b)
            bc_open_scope(b)
            if nd.b < 0:
                bc_add_var(cx, b, nd.sidx, TY_ERR)
            else:
                bc_add_var(cx, b, nd.sidx, TY_INT)
            bc_loop_body(cx, b, nd.c)
            bc_close_scope(b)
        elif nd.k == NK_RET:
            bc_ret_check(cx, b, i)
        elif nd.k == NK_CALL or nd.k == NK_MCALL:
            bc_use_expr(cx, b, i, MD_READ)
        bc_drop_stmt_loans(b)
        i = nd.nx
    bc_close_scope(b)

fn bc_check_structs(cx: &mut Cx):
    let mut i = 0
    while i < len(&cx.structs):
        let mut f = cx.structs[i].fields
        while f >= 0:
            let ft = cx.nodes[f].a
            let ln = cx.nodes[f].line
            if is_ref(ft):
                let amp = to_str("&")
                err_needle(cx, ln, to_str("0101"),
                              to_str("references cannot be stored inside structs, arrays or lists"),
                              &amp, to_str("reference type not allowed here"),
                              to_str("store the value itself (owned), or an index, instead of a reference"))
            f = cx.nodes[f].nx
        i += 1

fn bc_check_fn(cx: &mut Cx, f: int):
    let nd = cx.nodes[f]
    let mut b = bc_new_b()
    let mut nl0 = cx.nodes[f].nx
    let mut lim = 1000000
    while nl0 >= 0:
        let q = cx.nodes[nl0]
        if q.d2 < 0 and q.line > nd.line:
            if q.line < lim:
                lim = q.line
            nl0 = -1
        else:
            nl0 = q.nx
    b.fend = lim
    bc_open_scope(&mut b)
    let mut p = nd.b
    while p >= 0:
        let pt = cx.nodes[p].a
        let ps = cx.nodes[p].sidx
        let pl = cx.nodes[p].line
        bc_add_var_at(cx, &mut b, ps, pt, pl)
        p = cx.nodes[p].nx
    bc_count_stmt(cx, &mut b, nd.c)
    bc_body(cx, &mut b, nd.c)
    bc_close_scope(&mut b)

fn bc_check_all(cx: &mut Cx, prog: int):
    bc_check_structs(cx)
    let mut f = prog
    while f >= 0:
        if cx.nodes[f].d2 < 0:
            bc_check_fn(cx, f)
        f = cx.nodes[f].nx
    let mut q = 0
    while q < len(&cx.instfn):
        let fi = cx.instfn[q]
        bc_check_fn(cx, fi)
        q += 1

fn bc_use_global(cx: &mut Cx, gi: int, n: int, mode: int):
    let g = cx.globals[gi]
    let nm = text(&cx, g.sidx)
    let line = cx.nodes[n].line
    if mode == MD_MOVE:
        if bc_copy_of_ty(cx, g.ty) == 0:
            err(cx, line, to_str("cannot move out of the global `") + nm
                   + to_str("`; use `clone(&") + nm + to_str(")` instead"))
    elif mode == MD_WRITE:
        if g.ismut == 0:
            err(cx, line, to_str("cannot assign to the global `") + nm
                   + to_str("` because it is not declared `mut`"))

fn bc_uc_inc(b: &mut Bcx, sidx: int):
    let mut i = 0
    while i < len(&b.uses):
        if b.uses[i].sidx == sidx:
            b.uses[i].n += 1
            return
        i += 1
    push(&mut b.uses, UCnt(sidx, 1))

fn bc_uc_take(b: &mut Bcx, sidx: int) -> bool:
    let mut i = 0
    while i < len(&b.uses):
        if b.uses[i].sidx == sidx:
            if b.uses[i].n <= 1:
                b.uses[i].n = 0
                return true
            b.uses[i].n -= 1
            return false
        i += 1
    return true

fn bc_count_expr(cx: &Cx, b: &mut Bcx, n: int):
    if n < 0:
        return
    let nd = cx.nodes[n]
    if nd.k == NK_NAME:
        bc_uc_inc(b, nd.sidx)
        return
    if nd.k == NK_ADDR or nd.k == NK_FIELD:
        bc_count_expr(cx, b, nd.a)
        return
    if nd.k == NK_UN:
        bc_count_expr(cx, b, nd.b)
        return
    if nd.k == NK_DEREF:
        bc_count_expr(cx, b, nd.a)
        return
    if nd.k == NK_INDEX:
        bc_count_expr(cx, b, nd.a)
        bc_count_expr(cx, b, nd.b)
        return
    if nd.k == NK_BIN:
        bc_count_expr(cx, b, nd.b)
        bc_count_expr(cx, b, nd.c)
        return
    if nd.k == NK_STRUCTLIT or nd.k == NK_ARRLIT or nd.k == NK_CALL:
        let mut a0 = nd.a
        while a0 >= 0:
            bc_count_expr(cx, b, a0)
            a0 = cx.nodes[a0].nx
        return

fn bc_count_stmt(cx: &Cx, b: &mut Bcx, head: int):
    let mut i = head
    while i >= 0:
        let nd = cx.nodes[i]
        if nd.k == NK_LET:
            bc_count_expr(cx, b, nd.b)
        elif nd.k == NK_ASSIGN:
            bc_count_expr(cx, b, nd.b)
            bc_count_expr(cx, b, nd.c)
        elif nd.k == NK_IF:
            bc_count_expr(cx, b, nd.a)
            bc_count_stmt(cx, b, nd.b)
            let mut alt = nd.c
            while alt >= 0:
                let an = cx.nodes[alt]
                bc_count_expr(cx, b, an.a)
                bc_count_stmt(cx, b, an.b)
                alt = an.c
        elif nd.k == NK_WHILE:
            bc_count_expr(cx, b, nd.a)
            bc_count_stmt(cx, b, nd.b)
        elif nd.k == NK_FOR:
            bc_count_expr(cx, b, nd.a)
            bc_count_expr(cx, b, nd.b)
            bc_count_stmt(cx, b, nd.c)
        elif nd.k == NK_RET:
            bc_count_expr(cx, b, nd.b)
        elif nd.k == NK_CALL:
            bc_count_expr(cx, b, i)
        elif nd.k == NK_MATCH:
            bc_count_expr(cx, b, nd.a)
            let mut c = nd.b
            while c >= 0:
                bc_count_stmt(cx, b, cx.nodes[c].a)
                c = cx.nodes[c].nx
        i = nd.nx


permit fs_read "in/"
permit fs_write "out/"

fn report(cx: &mut Cx) -> int:
    let e = dg_render(cx)
    print(e)
    return 1

fn main():
    let src = read_file("in/input.fun")
    let mut cx = new_cx(src)
    let mode = read_file("in/mode")
    let mnraw = read_file("in/mainname")
    let mut mnn = to_str("")
    let mut mi = 0
    while mi < len(&mnraw):
        if char_at(&mnraw, mi) != 10:
            mnn += substr(&mnraw, mi, mi + 1)
        mi += 1
    cx.mainname = clone(&mnn)
    if len(&mnn) > 0:
        let mmi = add_str(&mut cx, mnn)
        push(&mut cx.imports, mmi)
    if mode == to_str("ext\n"):
        cx.ext = 1
    lex_run(&mut cx)
    if cx.nerr > 0:
        dg_trunc1(&mut cx)
        if is_syntax_halt(&cx) == 1:
            report(&mut cx)
            return
    let prog = parse_program(&mut cx)
    if cx.nerr > 0:
        dg_trunc1(&mut cx)
        if is_syntax_halt(&cx) == 1:
            report(&mut cx)
            return
    mo_pre(&mut cx, prog)
    collect_syms(&mut cx, prog)
    register_insts(&mut cx)
    trait_check(&mut cx)
    resolve_globals(&mut cx)
    discover(&mut cx, prog)
    mo_flush(&mut cx)
    bc_check_all(&mut cx, prog)
    res_check(&mut cx, prog)
    check_permits(&mut cx)
    emit_run(&mut cx, prog)
    if cx.nerr > 0:
        report(&mut cx)
        return
    let csrc = clone(&cx.out)
    write_file("out/input.c", csrc)
    let cmd = read_file("in/cmd")
    if cmd == to_str("check\n"):
        let n = len(&cx.syms)
        let mut pl = to_str("")
        if n != 1:
            pl = to_str("s")
        print(to_str("ok: ") + to_str(n) + to_str(" function") + pl
              + to_str(" analysed (including unused ones), no problems found"))
    else:
        print(to_str("FunC: ok, ") + to_str(len(&csrc)) + to_str(" bytes of C generated"))
