.class Lcom/jirbo/adcolony/k;
.super Ljava/lang/Object;


# static fields
.field static a:Lcom/jirbo/adcolony/z;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/jirbo/adcolony/z;

    invoke-direct {v0}, Lcom/jirbo/adcolony/z;-><init>()V

    sput-object v0, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a(I)I
    .locals 1

    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-gt p0, v0, :cond_0

    add-int/lit8 p0, p0, -0x30

    return p0

    :cond_0
    const/16 v0, 0x61

    if-lt p0, v0, :cond_1

    const/16 v0, 0x66

    if-gt p0, v0, :cond_1

    add-int/lit8 p0, p0, -0x57

    return p0

    :cond_1
    const/16 v0, 0x41

    if-lt p0, v0, :cond_2

    const/16 v0, 0x46

    if-gt p0, v0, :cond_2

    add-int/lit8 p0, p0, -0x37

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method static a(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$i;
    .locals 0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/f;->b()Lcom/jirbo/adcolony/s;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/s;)Lcom/jirbo/adcolony/ADCData$i;

    move-result-object p0

    return-object p0
.end method

.method static a(Lcom/jirbo/adcolony/s;)Lcom/jirbo/adcolony/ADCData$i;
    .locals 11

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->b()C

    move-result v1

    const/16 v2, 0x7b

    if-ne v1, v2, :cond_0

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->c(Lcom/jirbo/adcolony/s;)Lcom/jirbo/adcolony/ADCData$g;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v2, 0x5b

    if-ne v1, v2, :cond_1

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->d(Lcom/jirbo/adcolony/s;)Lcom/jirbo/adcolony/ADCData$c;

    move-result-object p0

    return-object p0

    :cond_1
    const/16 v2, 0x2d

    if-ne v1, v2, :cond_2

    :goto_0
    invoke-static {p0}, Lcom/jirbo/adcolony/k;->h(Lcom/jirbo/adcolony/s;)Lcom/jirbo/adcolony/ADCData$i;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :cond_2
    const/16 v2, 0x30

    if-lt v1, v2, :cond_3

    const/16 v2, 0x39

    if-gt v1, v2, :cond_3

    goto :goto_0

    :cond_3
    const/16 v2, 0x22

    const-string v3, "null"

    const-string v4, "false"

    const/16 v5, 0x6e

    const-string v6, "true"

    const/16 v7, 0x66

    const-string v8, ""

    const/16 v9, 0x74

    const/4 v10, 0x0

    if-eq v1, v2, :cond_d

    const/16 v2, 0x27

    if-ne v1, v2, :cond_4

    goto :goto_5

    :cond_4
    const/16 v2, 0x61

    if-lt v1, v2, :cond_5

    const/16 v2, 0x7a

    if-le v1, v2, :cond_8

    :cond_5
    const/16 v2, 0x41

    if-lt v1, v2, :cond_6

    const/16 v2, 0x5a

    if-le v1, v2, :cond_8

    :cond_6
    const/16 v2, 0x5f

    if-eq v1, v2, :cond_8

    const/16 v2, 0x24

    if-ne v1, v2, :cond_7

    goto :goto_1

    :cond_7
    return-object v0

    :cond_8
    :goto_1
    :try_start_1
    invoke-static {p0}, Lcom/jirbo/adcolony/k;->g(Lcom/jirbo/adcolony/s;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_9

    new-instance p0, Lcom/jirbo/adcolony/ADCData$f;

    invoke-direct {p0, v8}, Lcom/jirbo/adcolony/ADCData$f;-><init>(Ljava/lang/String;)V

    return-object p0

    :cond_9
    invoke-virtual {p0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v9, :cond_a

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    :goto_2
    sget-object p0, Lcom/jirbo/adcolony/ADCData;->a:Lcom/jirbo/adcolony/ADCData$i;

    return-object p0

    :cond_a
    if-ne v1, v7, :cond_b

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    :goto_3
    sget-object p0, Lcom/jirbo/adcolony/ADCData;->b:Lcom/jirbo/adcolony/ADCData$i;

    return-object p0

    :cond_b
    if-ne v1, v5, :cond_c

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    :goto_4
    sget-object p0, Lcom/jirbo/adcolony/ADCData;->c:Lcom/jirbo/adcolony/ADCData$i;

    return-object p0

    :cond_c
    new-instance v1, Lcom/jirbo/adcolony/ADCData$f;

    invoke-direct {v1, p0}, Lcom/jirbo/adcolony/ADCData$f;-><init>(Ljava/lang/String;)V

    return-object v1

    :cond_d
    :goto_5
    invoke-static {p0}, Lcom/jirbo/adcolony/k;->e(Lcom/jirbo/adcolony/s;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e

    new-instance p0, Lcom/jirbo/adcolony/ADCData$f;

    invoke-direct {p0, v8}, Lcom/jirbo/adcolony/ADCData$f;-><init>(Ljava/lang/String;)V

    return-object p0

    :cond_e
    invoke-virtual {p0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v9, :cond_f

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_2

    :cond_f
    if-ne v1, v7, :cond_10

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    goto :goto_3

    :cond_10
    if-ne v1, v5, :cond_11

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_4

    :cond_11
    new-instance v1, Lcom/jirbo/adcolony/ADCData$f;

    invoke-direct {v1, p0}, Lcom/jirbo/adcolony/ADCData$f;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v1

    :catch_0
    return-object v0
.end method

.method static a(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$i;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/jirbo/adcolony/s;

    invoke-direct {v0, p0}, Lcom/jirbo/adcolony/s;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/s;)Lcom/jirbo/adcolony/ADCData$i;

    move-result-object p0

    return-object p0
.end method

.method static a(Lcom/jirbo/adcolony/f;Lcom/jirbo/adcolony/ADCData$c;)V
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/f;->a()Lcom/jirbo/adcolony/y;

    move-result-object p0

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Lcom/jirbo/adcolony/ADCData$c;->a(Lcom/jirbo/adcolony/af;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/y;->d()V

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v0, "Saving empty property list."

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const-string p1, "[]"

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/y;->b(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/y;->b()V

    return-void
.end method

.method static a(Lcom/jirbo/adcolony/f;Lcom/jirbo/adcolony/ADCData$g;)V
    .locals 1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/f;->a()Lcom/jirbo/adcolony/y;

    move-result-object p0

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Lcom/jirbo/adcolony/ADCData$g;->a(Lcom/jirbo/adcolony/af;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/y;->d()V

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v0, "Saving empty property table."

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const-string p1, "{}"

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/y;->b(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/y;->b()V

    return-void
.end method

.method static a(Lcom/jirbo/adcolony/f;Lcom/jirbo/adcolony/ADCData$i;)V
    .locals 0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/f;->a()Lcom/jirbo/adcolony/y;

    move-result-object p0

    if-nez p1, :cond_0

    const-string p1, "null"

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/y;->b(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p0}, Lcom/jirbo/adcolony/ADCData$i;->a(Lcom/jirbo/adcolony/af;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/y;->d()V

    :goto_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/y;->b()V

    return-void
.end method

.method public static a([Ljava/lang/String;)V
    .locals 3

    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "==== ADCJSON Test ===="

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    new-instance p0, Lcom/jirbo/adcolony/f;

    const-string v0, "test.txt"

    invoke-direct {p0, v0}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$g;

    new-instance p0, Lcom/jirbo/adcolony/f;

    const-string v1, "test2.txt"

    invoke-direct {p0, v1}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/jirbo/adcolony/f;

    invoke-direct {v2, v0}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$i;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/f;Lcom/jirbo/adcolony/ADCData$i;)V

    new-instance p0, Lcom/jirbo/adcolony/f;

    const-string v0, "test3.txt"

    invoke-direct {p0, v0}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    new-instance v0, Lcom/jirbo/adcolony/f;

    invoke-direct {v0, v1}, Lcom/jirbo/adcolony/f;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$i;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/f;Lcom/jirbo/adcolony/ADCData$i;)V

    return-void
.end method

.method static b(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$g;
    .locals 1

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$i;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$i;->m()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$i;->n()Lcom/jirbo/adcolony/ADCData$g;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static b(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$g;
    .locals 1

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$i;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$i;->m()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$i;->n()Lcom/jirbo/adcolony/ADCData$g;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static b(Lcom/jirbo/adcolony/s;)V
    .locals 2

    :goto_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->b()C

    move-result v0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->a()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x20

    if-le v0, v1, :cond_0

    const/16 v1, 0x7e

    if-le v0, v1, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->c()C

    goto :goto_0

    :cond_1
    return-void
.end method

.method static c(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$c;
    .locals 1

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/f;)Lcom/jirbo/adcolony/ADCData$i;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$i;->f()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$i;->h()Lcom/jirbo/adcolony/ADCData$c;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static c(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$c;
    .locals 1

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/ADCData$i;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$i;->f()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/ADCData$i;->h()Lcom/jirbo/adcolony/ADCData$c;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static c(Lcom/jirbo/adcolony/s;)Lcom/jirbo/adcolony/ADCData$g;
    .locals 5

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    const/16 v0, 0x7b

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-static {p0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    new-instance v0, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    const/16 v2, 0x7d

    invoke-virtual {p0, v2}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v3

    if-nez v3, :cond_3

    :goto_0
    invoke-static {p0}, Lcom/jirbo/adcolony/k;->g(Lcom/jirbo/adcolony/s;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    const/16 v4, 0x3a

    invoke-virtual {p0, v4}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v4

    if-nez v4, :cond_1

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    goto :goto_1

    :cond_1
    invoke-static {p0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/s;)Lcom/jirbo/adcolony/ADCData$i;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/jirbo/adcolony/ADCData$g;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$i;)V

    :goto_1
    invoke-static {p0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    const/16 v3, 0x2c

    invoke-virtual {p0, v3}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v2}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result p0

    if-nez p0, :cond_3

    return-object v1

    :cond_3
    return-object v0
.end method

.method static d(Lcom/jirbo/adcolony/s;)Lcom/jirbo/adcolony/ADCData$c;
    .locals 4

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    const/16 v0, 0x5b

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-static {p0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    new-instance v0, Lcom/jirbo/adcolony/ADCData$c;

    invoke-direct {v0}, Lcom/jirbo/adcolony/ADCData$c;-><init>()V

    const/16 v2, 0x5d

    invoke-virtual {p0, v2}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v3

    if-nez v3, :cond_2

    :goto_0
    invoke-static {p0}, Lcom/jirbo/adcolony/k;->a(Lcom/jirbo/adcolony/s;)Lcom/jirbo/adcolony/ADCData$i;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/jirbo/adcolony/ADCData$c;->a(Lcom/jirbo/adcolony/ADCData$i;)Lcom/jirbo/adcolony/ADCData$c;

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    const/16 v3, 0x2c

    invoke-virtual {p0, v3}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v2}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result p0

    if-nez p0, :cond_2

    return-object v1

    :cond_2
    return-object v0
.end method

.method static e(Lcom/jirbo/adcolony/s;)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    const/16 v0, 0x22

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x27

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v0, 0x27

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->a()Z

    move-result v1

    if-nez v1, :cond_2

    const-string p0, ""

    return-object p0

    :cond_2
    sget-object v1, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/z;->a()V

    :goto_1
    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->c()C

    move-result v1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->a()Z

    move-result v2

    if-eqz v2, :cond_9

    if-eq v1, v0, :cond_9

    const/16 v2, 0x5c

    if-ne v1, v2, :cond_8

    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->c()C

    move-result v1

    const/16 v2, 0x62

    if-ne v1, v2, :cond_3

    sget-object v1, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    const/16 v2, 0x8

    :goto_2
    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/z;->b(C)V

    goto :goto_1

    :cond_3
    const/16 v2, 0x66

    if-ne v1, v2, :cond_4

    sget-object v1, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    const/16 v2, 0xc

    goto :goto_2

    :cond_4
    const/16 v2, 0x6e

    if-ne v1, v2, :cond_5

    sget-object v1, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    const/16 v2, 0xa

    goto :goto_2

    :cond_5
    const/16 v2, 0x72

    if-ne v1, v2, :cond_6

    sget-object v1, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    const/16 v2, 0xd

    goto :goto_2

    :cond_6
    const/16 v2, 0x74

    if-ne v1, v2, :cond_7

    sget-object v1, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    const/16 v2, 0x9

    goto :goto_2

    :cond_7
    const/16 v2, 0x75

    if-ne v1, v2, :cond_8

    sget-object v1, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->f(Lcom/jirbo/adcolony/s;)C

    move-result v2

    goto :goto_2

    :cond_8
    sget-object v2, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/z;->b(C)V

    goto :goto_1

    :cond_9
    sget-object p0, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/z;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static f(Lcom/jirbo/adcolony/s;)C
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v0, v2, :cond_1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    shl-int/lit8 v1, v1, 0x4

    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->c()C

    move-result v2

    invoke-static {v2}, Lcom/jirbo/adcolony/k;->a(I)I

    move-result v2

    or-int/2addr v1, v2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    int-to-char p0, v1

    return p0
.end method

.method static g(Lcom/jirbo/adcolony/s;)Ljava/lang/String;
    .locals 3

    invoke-static {p0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->b()C

    move-result v0

    const/16 v1, 0x22

    if-eq v0, v1, :cond_6

    const/16 v1, 0x27

    if-ne v0, v1, :cond_0

    goto :goto_2

    :cond_0
    sget-object v1, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/z;->a()V

    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_5

    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->a()Z

    move-result v2

    if-eqz v2, :cond_5

    const/16 v2, 0x61

    if-lt v0, v2, :cond_1

    const/16 v2, 0x7a

    if-le v0, v2, :cond_4

    :cond_1
    const/16 v2, 0x41

    if-lt v0, v2, :cond_2

    const/16 v2, 0x5a

    if-le v0, v2, :cond_4

    :cond_2
    const/16 v2, 0x5f

    if-eq v0, v2, :cond_4

    const/16 v2, 0x24

    if-ne v0, v2, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->c()C

    sget-object v2, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    int-to-char v0, v0

    invoke-virtual {v2, v0}, Lcom/jirbo/adcolony/z;->b(C)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/s;->b()C

    move-result v0

    goto :goto_0

    :cond_5
    sget-object p0, Lcom/jirbo/adcolony/k;->a:Lcom/jirbo/adcolony/z;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/z;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    :goto_2
    invoke-static {p0}, Lcom/jirbo/adcolony/k;->e(Lcom/jirbo/adcolony/s;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static h(Lcom/jirbo/adcolony/s;)Lcom/jirbo/adcolony/ADCData$i;
    .locals 22

    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    const/16 v1, 0x2d

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v0}, Lcom/jirbo/adcolony/k;->b(Lcom/jirbo/adcolony/s;)V

    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    goto :goto_0

    :cond_0
    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    :goto_0
    invoke-virtual {v0}, Lcom/jirbo/adcolony/s;->b()C

    move-result v2

    const-wide/16 v9, 0x0

    :goto_1
    invoke-virtual {v0}, Lcom/jirbo/adcolony/s;->a()Z

    move-result v11

    const/16 v12, 0x39

    const-wide/high16 v13, 0x4024000000000000L    # 10.0

    const/16 v15, 0x30

    if-eqz v11, :cond_1

    if-lt v2, v15, :cond_1

    if-gt v2, v12, :cond_1

    invoke-virtual {v0}, Lcom/jirbo/adcolony/s;->c()C

    add-int/lit8 v2, v2, -0x30

    int-to-double v11, v2

    invoke-virtual {v0}, Lcom/jirbo/adcolony/s;->b()C

    move-result v2

    mul-double v9, v9, v13

    add-double/2addr v9, v11

    goto :goto_1

    :cond_1
    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v2

    const/4 v11, 0x1

    const/16 v16, 0x0

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Lcom/jirbo/adcolony/s;->b()C

    move-result v2

    const-wide/16 v3, 0x0

    const-wide/16 v17, 0x0

    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    :goto_2
    invoke-virtual {v0}, Lcom/jirbo/adcolony/s;->a()Z

    move-result v21

    if-eqz v21, :cond_2

    if-lt v2, v15, :cond_2

    if-gt v2, v12, :cond_2

    invoke-virtual {v0}, Lcom/jirbo/adcolony/s;->c()C

    mul-double v17, v17, v13

    add-int/lit8 v2, v2, -0x30

    int-to-double v7, v2

    add-double v17, v17, v7

    add-double v3, v3, v19

    invoke-virtual {v0}, Lcom/jirbo/adcolony/s;->b()C

    move-result v2

    goto :goto_2

    :cond_2
    invoke-static {v13, v14, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    div-double v17, v17, v2

    add-double v9, v9, v17

    const/4 v2, 0x1

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    :goto_3
    const/16 v3, 0x65

    invoke-virtual {v0, v3}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v3

    if-nez v3, :cond_4

    const/16 v3, 0x45

    invoke-virtual {v0, v3}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v3

    if-eqz v3, :cond_8

    :cond_4
    const/16 v3, 0x2b

    invoke-virtual {v0, v3}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v3

    if-nez v3, :cond_5

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/s;->a(C)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    const/4 v11, 0x0

    :goto_4
    invoke-virtual {v0}, Lcom/jirbo/adcolony/s;->b()C

    move-result v1

    const-wide/16 v7, 0x0

    :goto_5
    invoke-virtual {v0}, Lcom/jirbo/adcolony/s;->a()Z

    move-result v3

    if-eqz v3, :cond_6

    if-lt v1, v15, :cond_6

    if-gt v1, v12, :cond_6

    invoke-virtual {v0}, Lcom/jirbo/adcolony/s;->c()C

    mul-double v7, v7, v13

    add-int/lit8 v1, v1, -0x30

    int-to-double v3, v1

    add-double/2addr v7, v3

    invoke-virtual {v0}, Lcom/jirbo/adcolony/s;->b()C

    move-result v1

    goto :goto_5

    :cond_6
    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    if-eqz v11, :cond_7

    div-double/2addr v9, v0

    goto :goto_6

    :cond_7
    mul-double v9, v9, v0

    :cond_8
    :goto_6
    mul-double v5, v5, v9

    if-nez v2, :cond_a

    double-to-int v0, v5

    int-to-double v1, v0

    cmpl-double v3, v5, v1

    if-eqz v3, :cond_9

    goto :goto_7

    :cond_9
    new-instance v1, Lcom/jirbo/adcolony/ADCData$b;

    invoke-direct {v1, v0}, Lcom/jirbo/adcolony/ADCData$b;-><init>(I)V

    return-object v1

    :cond_a
    :goto_7
    new-instance v0, Lcom/jirbo/adcolony/ADCData$e;

    invoke-direct {v0, v5, v6}, Lcom/jirbo/adcolony/ADCData$e;-><init>(D)V

    return-object v0
.end method
