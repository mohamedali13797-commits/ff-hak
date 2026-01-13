Enter.class public Lcom/zet_app/FloatingService;
.super Landroid/app/Service;

.method public onCreate()V
    .registers 15  # مساحة كافية لمنع الانهيار
    .prologue

    # تحميل مكتبة ZET_Core
    const-string v0, "ZET_Core"
    :try_start_0
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    return-void
    :catch_0
    goto :try_end_0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3
    const/4 v0, 0x0
    return-object v0
.end method
