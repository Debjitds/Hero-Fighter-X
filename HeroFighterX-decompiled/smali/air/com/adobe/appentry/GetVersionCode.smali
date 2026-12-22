.class public Lair/com/adobe/appentry/GetVersionCode;
.super Ljava/lang/Object;
.source "GetVersionCode.java"


# static fields
.field public static AIR_BUILD_VERSION:Ljava/lang/String; = "51.2.2.6"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAbi()Ljava/lang/String;
    .locals 2

    .line 32
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 1

    .line 26
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "51.2.2.6"

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method
