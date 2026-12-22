.class public Lcom/chartboost/sdk/impl/y;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/lang/String;)J
    .locals 2

    :try_start_0
    invoke-static {p0}, Lorg/apache/http/impl/cookie/DateUtils;->parseDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0
    :try_end_0
    .catch Lorg/apache/http/impl/cookie/DateParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static a(Lcom/chartboost/sdk/impl/i;)Lcom/chartboost/sdk/impl/b$a;
    .locals 13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/i;->c:Ljava/util/Map;

    const-string v3, "Date"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-wide/16 v4, 0x0

    if-eqz v3, :cond_0

    invoke-static {v3}, Lcom/chartboost/sdk/impl/y;->a(Ljava/lang/String;)J

    move-result-wide v6

    goto :goto_0

    :cond_0
    move-wide v6, v4

    :goto_0
    const-string v3, "Cache-Control"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v8, 0x0

    if-eqz v3, :cond_7

    const-string v9, ","

    invoke-virtual {v3, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    move-wide v9, v4

    :goto_1
    array-length v11, v3

    if-lt v8, v11, :cond_1

    const/4 v8, 0x1

    goto :goto_4

    :cond_1
    aget-object v11, v3, v8

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    const-string v12, "no-cache"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_6

    const-string v12, "no-store"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    goto :goto_3

    :cond_2
    const-string v12, "max-age="

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_3

    const/16 v12, 0x8

    :try_start_0
    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :cond_3
    const-string v12, "must-revalidate"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_4

    const-string v12, "proxy-revalidate"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    :cond_4
    move-wide v9, v4

    :catch_0
    :cond_5
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_6
    :goto_3
    const/4 p0, 0x0

    goto :goto_7

    :cond_7
    move-wide v9, v4

    :goto_4
    const-string v3, "Expires"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_8

    invoke-static {v3}, Lcom/chartboost/sdk/impl/y;->a(Ljava/lang/String;)J

    move-result-wide v11

    goto :goto_5

    :cond_8
    move-wide v11, v4

    :goto_5
    const-string v3, "ETag"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v8, :cond_9

    const-wide/16 v4, 0x3e8

    mul-long v9, v9, v4

    add-long v4, v0, v9

    goto :goto_6

    :cond_9
    cmp-long v8, v6, v4

    if-lez v8, :cond_a

    cmp-long v8, v11, v6

    if-ltz v8, :cond_a

    sub-long/2addr v11, v6

    add-long v4, v0, v11

    :cond_a
    :goto_6
    new-instance v0, Lcom/chartboost/sdk/impl/b$a;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/b$a;-><init>()V

    iget-object p0, p0, Lcom/chartboost/sdk/impl/i;->b:[B

    iput-object p0, v0, Lcom/chartboost/sdk/impl/b$a;->a:[B

    iput-object v3, v0, Lcom/chartboost/sdk/impl/b$a;->b:Ljava/lang/String;

    iput-wide v4, v0, Lcom/chartboost/sdk/impl/b$a;->e:J

    iget-wide v3, v0, Lcom/chartboost/sdk/impl/b$a;->e:J

    iput-wide v3, v0, Lcom/chartboost/sdk/impl/b$a;->d:J

    iput-wide v6, v0, Lcom/chartboost/sdk/impl/b$a;->c:J

    iput-object v2, v0, Lcom/chartboost/sdk/impl/b$a;->f:Ljava/util/Map;

    move-object p0, v0

    :goto_7
    return-object p0
.end method
