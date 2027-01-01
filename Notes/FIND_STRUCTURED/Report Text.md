## Report Info


**User Action**: `plugin execution command`  
**Sender**: `ResultReturner`  
**Report Timestamp**: `2026-08-07 15:39:15.613 UTC`  
##

## Termux:API Error

```
Error in ResultReturner:
java.io.IOException: Connection refused
	at android.net.LocalSocketImpl.connectLocal(Native Method)
	at android.net.LocalSocketImpl.connect(LocalSocketImpl.java:259)
	at android.net.LocalSocket.connect(LocalSocket.java:162)
	at com.termux.api.util.ResultReturner.lambda$returnData$0(SourceFile:250)
	at com.termux.api.util.ResultReturner.$r8$lambda$RFR2zSHu5FsJH7JvuCx4CPnUmMY(SourceFile:0)
	at com.termux.api.util.ResultReturner$$ExternalSyntheticLambda0.run(SourceFile:0)
	at java.lang.Thread.run(Thread.java:1572)
	Suppressed: java.lang.Exception: Called by:
		at com.termux.api.util.ResultReturner.returnData(SourceFile:239)
		at com.termux.api.apis.ClipboardAPI.onReceive(SourceFile:30)
		at com.termux.api.TermuxApiReceiver.doWork(SourceFile:119)
		at com.termux.api.TermuxApiReceiver.onReceive(SourceFile:65)
		at android.app.ActivityThread.handleReceiver(ActivityThread.java:4558)
		at android.app.ActivityThread.-$$Nest$mhandleReceiver(ActivityThread.java:0)
		at android.app.ActivityThread$H.handleMessage(ActivityThread.java:2348)
		at android.os.Handler.dispatchMessage(Handler.java:106)
		at android.os.Looper.loopOnce(Looper.java:205)
		at android.os.Looper.loop(Looper.java:294)
		at android.app.ActivityThread.main(ActivityThread.java:8376)
		at java.lang.reflect.Method.invoke(Native Method)
		at com.android.internal.os.RuntimeInit$MethodAndArgsCaller.run(RuntimeInit.java:640)
		at com.android.internal.os.ZygoteInit.main(ZygoteInit.java:982)

```



## Termux:API App Info (Current)

**APP_NAME**: `Termux:API`  
**PACKAGE_NAME**: `com.termux.api`  
**VERSION_NAME**: `0.53.0`  
**VERSION_CODE**: `1002`  
**UID**: `10222`  
**TARGET_SDK**: `28`  
**IS_DEBUGGABLE_BUILD**: `false`  
**SE_PROCESS_CONTEXT**: `u:r:untrusted_app_27:s0:c222,c256,c512,c768`  
**SE_FILE_CONTEXT**: `u:object_r:app_data_file:s0:c222,c256,c512,c768`  
**SE_INFO**: `default:targetSdkVersion=28:complete`  
**APK_RELEASE**: `F-Droid`  
**SIGNING_CERTIFICATE_SHA256_DIGEST**: `228FB2CFE90831C1499EC3CCAF61E96E8E1CE70766B9474672CE427334D41C42`  
##


## Termux App Info

**APP_NAME**: `Termux`  
**PACKAGE_NAME**: `com.termux`  
**VERSION_NAME**: `0.119.0-beta.3`  
**VERSION_CODE**: `1022`  
**UID**: `10222`  
**TARGET_SDK**: `28`  
**IS_DEBUGGABLE_BUILD**: `false`  
**SE_PROCESS_CONTEXT**: `u:r:untrusted_app_27:s0:c222,c256,c512,c768`  
**SE_FILE_CONTEXT**: `u:object_r:app_data_file:s0:c222,c256,c512,c768`  
**SE_INFO**: `default:targetSdkVersion=28:complete`  
**TERMUX_APP_PACKAGE_MANAGER**: -  
**TERMUX_APP_PACKAGE_VARIANT**: -  
**APK_RELEASE**: `F-Droid`  
**SIGNING_CERTIFICATE_SHA256_DIGEST**: `228FB2CFE90831C1499EC3CCAF61E96E8E1CE70766B9474672CE427334D41C42`  
##


## Device Info

### Software

**OS_VERSION**: `5.15.149-android13-8-00008-gbe074b05e5af-ab12096863`  
**SDK_INT**: `34`  
**RELEASE**: `14`  
**ID**: `UP1A.231005.007`  
**DISPLAY**: `Safaricom_Neon Ultra 2_dual_Onfon_14_V04_20250928`  
**INCREMENTAL**: `155onfon.250927`  
**SECURITY_PATCH**: `2025-09-05`  
**IS_DEBUGGABLE**: `0`  
**IS_TREBLE_ENABLED**: `true`  
**TYPE**: `user`  
**TAGS**: `release-keys`  
**MAX_PHANTOM_PROCESSES**: - (*Requires `DUMP` and `PACKAGE_USAGE_STATS` permission*)  
**MONITOR_PHANTOM_PROCS**: `true`  
**DEVICE_CONFIG_SYNC_DISABLED**: -  

### Hardware

**MANUFACTURER**: `Safaricom`  
**BRAND**: `Safaricom`  
**MODEL**: `Neon Ultra 2 O`  
**PRODUCT**: `Neon_Ultra_2_S`  
**BOARD**: `s9863a1h10`  
**HARDWARE**: `s9863a1h10`  
**DEVICE**: `Neon_Ultra_2_S`  
**SUPPORTED_ABIS**: `arm64-v8a, armeabi-v7a, armeabi`  
##
