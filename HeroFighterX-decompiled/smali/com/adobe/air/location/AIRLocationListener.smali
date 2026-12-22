.class public Lcom/adobe/air/location/AIRLocationListener;
.super Ljava/lang/Object;
.source "AIRLocationListener.java"

# interfaces
.implements Landroid/location/LocationListener;


# static fields
.field private static final TIMEOUT_INTERVAL:I = 0x3a98


# instance fields
.field private m_geoObj:Lcom/adobe/air/location/Geolocation;


# direct methods
.method public constructor <init>(Lcom/adobe/air/location/Geolocation;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    return-void
.end method

.method private isRegionFullyContained(DDFDDF)Z
    .locals 10

    const/4 v0, 0x5

    .line 195
    new-array v9, v0, [F

    move-wide v1, p1

    move-wide v3, p3

    move-wide/from16 v5, p6

    move-wide/from16 v7, p8

    .line 196
    invoke-static/range {v1 .. v9}, Landroid/location/Location;->distanceBetween(DDDD[F)V

    const/4 p1, 0x0

    .line 197
    aget p2, v9, p1

    sub-float p3, p10, p5

    .line 198
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpg-float p2, p2, p3

    if-gtz p2, :cond_0

    const/4 p1, 0x1

    :cond_0
    return p1
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .locals 28

    move-object/from16 v0, p0

    if-eqz p1, :cond_5

    .line 48
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v1

    .line 50
    iget-object v2, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-object v2, v2, Lcom/adobe/air/location/Geolocation;->m_currentTime:Landroid/text/format/Time;

    invoke-virtual {v2}, Landroid/text/format/Time;->setToNow()V

    .line 52
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v11

    .line 53
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v13

    .line 54
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v2

    .line 56
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getAccuracy()F

    move-result v15

    .line 57
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getAccuracy()F

    move-result v4

    .line 58
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getSpeed()F

    move-result v5

    .line 59
    iget-object v6, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-object v6, v6, Lcom/adobe/air/location/Geolocation;->m_currentTime:Landroid/text/format/Time;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v8

    .line 63
    const-string v6, "gps"

    invoke-virtual {v1, v6}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_0

    .line 65
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-boolean v7, v1, Lcom/adobe/air/location/Geolocation;->m_ignoreLastGPSValue:Z

    .line 67
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-wide v11, v1, Lcom/adobe/air/location/Geolocation;->m_gpsLatitude:D

    .line 68
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-wide v13, v1, Lcom/adobe/air/location/Geolocation;->m_gpsLongitude:D

    .line 69
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-wide v2, v1, Lcom/adobe/air/location/Geolocation;->m_gpsAltitude:D

    .line 70
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput v15, v1, Lcom/adobe/air/location/Geolocation;->m_gpsHorizontalAaccuracy:F

    .line 71
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput v4, v1, Lcom/adobe/air/location/Geolocation;->m_gpsVerticalAccuracy:F

    .line 72
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput v5, v1, Lcom/adobe/air/location/Geolocation;->m_gpsSpeed:F

    .line 73
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-object v6, v1, Lcom/adobe/air/location/Geolocation;->m_currentTime:Landroid/text/format/Time;

    invoke-virtual {v6, v7}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v6

    iput-wide v6, v1, Lcom/adobe/air/location/Geolocation;->m_gpsTimestamp:J

    goto/16 :goto_1

    .line 75
    :cond_0
    const-string v6, "network"

    invoke-virtual {v1, v6}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_4

    .line 77
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-wide v11, v1, Lcom/adobe/air/location/Geolocation;->m_networkLatitude:D

    .line 78
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-wide v13, v1, Lcom/adobe/air/location/Geolocation;->m_networkLongitude:D

    .line 79
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-wide v2, v1, Lcom/adobe/air/location/Geolocation;->m_networkAltitude:D

    .line 80
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput v15, v1, Lcom/adobe/air/location/Geolocation;->m_networkHorizontalAaccuracy:F

    .line 81
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput v4, v1, Lcom/adobe/air/location/Geolocation;->m_networkVerticalAccuracy:F

    .line 82
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput v5, v1, Lcom/adobe/air/location/Geolocation;->m_networkSpeed:F

    .line 83
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-object v6, v1, Lcom/adobe/air/location/Geolocation;->m_currentTime:Landroid/text/format/Time;

    invoke-virtual {v6, v7}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v6

    iput-wide v6, v1, Lcom/adobe/air/location/Geolocation;->m_networkTimestamp:J

    .line 89
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean v1, v1, Lcom/adobe/air/location/Geolocation;->m_ignoreLastGPSValue:Z

    if-nez v1, :cond_2

    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-wide v6, v1, Lcom/adobe/air/location/Geolocation;->m_networkTimestamp:J

    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    move-wide/from16 v16, v2

    iget-wide v1, v1, Lcom/adobe/air/location/Geolocation;->m_gpsTimestamp:J

    sub-long/2addr v6, v1

    const-wide/16 v1, 0x3a98

    cmp-long v3, v6, v1

    if-gez v3, :cond_1

    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget v1, v1, Lcom/adobe/air/location/Geolocation;->m_networkHorizontalAaccuracy:F

    iget-object v2, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget v2, v2, Lcom/adobe/air/location/Geolocation;->m_gpsHorizontalAaccuracy:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-wide v1, v1, Lcom/adobe/air/location/Geolocation;->m_gpsLatitude:D

    iget-object v3, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-wide v6, v3, Lcom/adobe/air/location/Geolocation;->m_gpsLongitude:D

    iget-object v3, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget v3, v3, Lcom/adobe/air/location/Geolocation;->m_gpsHorizontalAaccuracy:F

    iget-object v10, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    move-wide/from16 v18, v1

    iget-wide v1, v10, Lcom/adobe/air/location/Geolocation;->m_networkLatitude:D

    iget-object v10, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    move-wide/from16 v20, v1

    iget-wide v1, v10, Lcom/adobe/air/location/Geolocation;->m_networkLongitude:D

    iget-object v10, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget v10, v10, Lcom/adobe/air/location/Geolocation;->m_networkHorizontalAaccuracy:F

    move/from16 v24, v4

    move/from16 v25, v5

    move-wide/from16 v26, v8

    move-wide/from16 v22, v16

    move-wide v8, v1

    move v5, v3

    move-wide v3, v6

    move-wide/from16 v1, v18

    move-wide/from16 v6, v20

    .line 93
    invoke-direct/range {v0 .. v10}, Lcom/adobe/air/location/AIRLocationListener;->isRegionFullyContained(DDFDDF)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_1
    move/from16 v24, v4

    move/from16 v25, v5

    move-wide/from16 v26, v8

    move-wide/from16 v22, v16

    goto :goto_0

    :cond_2
    move-wide/from16 v22, v2

    move/from16 v24, v4

    move/from16 v25, v5

    move-wide/from16 v26, v8

    .line 103
    :cond_3
    :goto_0
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/adobe/air/location/Geolocation;->m_ignoreLastGPSValue:Z

    goto :goto_2

    :cond_4
    :goto_1
    move-wide/from16 v22, v2

    move/from16 v24, v4

    move/from16 v25, v5

    move-wide/from16 v26, v8

    .line 112
    :goto_2
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-wide v11, v1, Lcom/adobe/air/location/Geolocation;->m_latitude:D

    .line 113
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-wide v13, v1, Lcom/adobe/air/location/Geolocation;->m_longitude:D

    .line 114
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    move-wide/from16 v2, v22

    iput-wide v2, v1, Lcom/adobe/air/location/Geolocation;->m_altitude:D

    .line 115
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput v15, v1, Lcom/adobe/air/location/Geolocation;->m_horizontalAaccuracy:F

    .line 116
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    move/from16 v2, v24

    iput v2, v1, Lcom/adobe/air/location/Geolocation;->m_verticalAccuracy:F

    .line 117
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    move/from16 v2, v25

    iput v2, v1, Lcom/adobe/air/location/Geolocation;->m_speed:F

    .line 118
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    move-wide/from16 v2, v26

    iput-wide v2, v1, Lcom/adobe/air/location/Geolocation;->m_timestamp:J

    .line 123
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean v1, v1, Lcom/adobe/air/location/Geolocation;->m_EventSourceExists:Z

    if-eqz v1, :cond_5

    .line 126
    iget-object v1, v0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-wide v2, v1, Lcom/adobe/air/location/Geolocation;->m_objectPointer:J

    invoke-virtual {v1, v2, v3}, Lcom/adobe/air/location/Geolocation;->updateGeolocationCache(J)V

    :cond_5
    :goto_3
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 4

    .line 136
    iget-object v0, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean v0, v0, Lcom/adobe/air/location/Geolocation;->m_isGPSProviderEnabled:Z

    .line 137
    iget-object v1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean v1, v1, Lcom/adobe/air/location/Geolocation;->m_isNetworkProviderEnabled:Z

    .line 141
    const-string v2, "gps"

    invoke-virtual {p1, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 142
    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-boolean v3, p1, Lcom/adobe/air/location/Geolocation;->m_isGPSProviderEnabled:Z

    goto :goto_0

    .line 143
    :cond_0
    const-string v2, "network"

    invoke-virtual {p1, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    .line 144
    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-boolean v3, p1, Lcom/adobe/air/location/Geolocation;->m_isNetworkProviderEnabled:Z

    .line 149
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean p1, p1, Lcom/adobe/air/location/Geolocation;->m_isGPSProviderEnabled:Z

    if-ne v0, p1, :cond_2

    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean p1, p1, Lcom/adobe/air/location/Geolocation;->m_isNetworkProviderEnabled:Z

    if-ne v1, p1, :cond_2

    goto :goto_1

    .line 153
    :cond_2
    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean p1, p1, Lcom/adobe/air/location/Geolocation;->m_EventSourceExists:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean p1, p1, Lcom/adobe/air/location/Geolocation;->m_isGPSProviderEnabled:Z

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean p1, p1, Lcom/adobe/air/location/Geolocation;->m_isNetworkProviderEnabled:Z

    if-nez p1, :cond_3

    .line 156
    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-wide v0, p1, Lcom/adobe/air/location/Geolocation;->m_objectPointer:J

    invoke-virtual {p1, v3, v0, v1}, Lcom/adobe/air/location/Geolocation;->setGeolocationStatus(ZJ)V

    :cond_3
    :goto_1
    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 4

    .line 161
    iget-object v0, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean v0, v0, Lcom/adobe/air/location/Geolocation;->m_isGPSProviderEnabled:Z

    .line 162
    iget-object v1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean v1, v1, Lcom/adobe/air/location/Geolocation;->m_isNetworkProviderEnabled:Z

    .line 166
    const-string v2, "gps"

    invoke-virtual {p1, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_0

    .line 168
    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-boolean v3, p1, Lcom/adobe/air/location/Geolocation;->m_isGPSProviderEnabled:Z

    .line 169
    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean p1, p1, Lcom/adobe/air/location/Geolocation;->m_EventSourceExists:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean p1, p1, Lcom/adobe/air/location/Geolocation;->m_isNetworkProviderEnabled:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean p1, p1, Lcom/adobe/air/location/Geolocation;->m_isGPSProviderEnabled:Z

    if-eq v0, p1, :cond_1

    .line 172
    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-wide v0, p1, Lcom/adobe/air/location/Geolocation;->m_objectPointer:J

    invoke-virtual {p1, v3, v0, v1}, Lcom/adobe/air/location/Geolocation;->setGeolocationStatus(ZJ)V

    return-void

    .line 175
    :cond_0
    const-string v0, "network"

    invoke-virtual {p1, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    .line 177
    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iput-boolean v3, p1, Lcom/adobe/air/location/Geolocation;->m_isNetworkProviderEnabled:Z

    .line 178
    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean p1, p1, Lcom/adobe/air/location/Geolocation;->m_EventSourceExists:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean p1, p1, Lcom/adobe/air/location/Geolocation;->m_isGPSProviderEnabled:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-boolean p1, p1, Lcom/adobe/air/location/Geolocation;->m_isNetworkProviderEnabled:Z

    if-eq v1, p1, :cond_1

    .line 181
    iget-object p1, p0, Lcom/adobe/air/location/AIRLocationListener;->m_geoObj:Lcom/adobe/air/location/Geolocation;

    iget-wide v0, p1, Lcom/adobe/air/location/Geolocation;->m_objectPointer:J

    invoke-virtual {p1, v3, v0, v1}, Lcom/adobe/air/location/Geolocation;->setGeolocationStatus(ZJ)V

    :cond_1
    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method
