.class public Lcom/acecommgroup/aumeoengine/LocalTonePlayer;
.super Ljava/lang/Object;
.source "LocalTonePlayer.java"


# static fields
.field private static currentTrack:Landroid/media/AudioTrack;

.field private static lock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/acecommgroup/aumeoengine/LocalTonePlayer;->lock:Ljava/lang/Object;

    const/4 v0, 0x0

    sput-object v0, Lcom/acecommgroup/aumeoengine/LocalTonePlayer;->currentTrack:Landroid/media/AudioTrack;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# Play a tone extracted from a 10-byte BT command array
# p0 = byte[] command [0xF5, freq_lo, freq_hi, side, amp_lo, amp_hi, fullamp_lo, fullamp_hi, 0, 0]
# p1 = duration in milliseconds
.method public static playFromCommand([BI)V
    .locals 7

    # Validate array length
    array-length v0, p0

    const/16 v1, 0x8

    if-ge v0, v1, :cond_len_ok

    return-void

    :cond_len_ok
    # Check if this is a playTone command (first byte == 0xF5)
    const/4 v0, 0x0

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0xf5

    if-eq v0, v1, :cond_is_tone

    return-void

    :cond_is_tone
    # Extract frequency: (byte[1] & 0xFF) | ((byte[2] & 0xFF) << 8)
    const/4 v0, 0x1

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1
    # v0 = frequencyHz

    # Extract side: byte[3] & 0xFF (0=left, 1=right)
    const/4 v1, 0x3

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff
    # v1 = side

    # Extract fullamp: (byte[6] & 0xFF) | ((byte[7] & 0xFF) << 8)
    const/4 v2, 0x6

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    const/4 v3, 0x7

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3
    # v2 = fullamp (0..32767)

    # amplitude = (fullamp / 32767.0)^2
    int-to-double v3, v2

    const-wide v5, 0x40DFFFC000000000L    # 32767.0

    div-double/2addr v3, v5
    # v3-v4 = sqrt(amplitude)

    mul-double v5, v3, v3
    # v5-v6 = amplitude

    # playTone(frequencyHz, amplitude, durationMs, side)
    invoke-static {v0, v5, v6, p1, v1}, Lcom/acecommgroup/aumeoengine/LocalTonePlayer;->playTone(IDII)V

    return-void
.end method


# Generate and play a sine wave tone via AudioTrack (MODE_STATIC)
# p0 = int frequencyHz
# p1-p2 = double amplitude (0.0 - 1.0)
# p3 = int durationMs
# p4 = int side (0=left, 1=right)
.method public static playTone(IDII)V
    .locals 14

    # Stop any previous tone
    invoke-static {}, Lcom/acecommgroup/aumeoengine/LocalTonePlayer;->stopTone()V

    # Log
    const-string v0, "LocalTone"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "freq="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " amp="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v2, p1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, " side="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v3, p4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    # --- Generate PCM samples ---
    # sampleRate = 44100
    const v0, 0xac44

    # numSamples = sampleRate * durationMs / 1000
    mul-int v1, v0, p3

    div-int/lit16 v1, v1, 0x3e8

    # stereo interleaved: numSamples * 2 shorts
    mul-int/lit8 v2, v1, 0x2

    new-array v2, v2, [S

    # angularStep = 2*PI*freq / sampleRate
    const-wide v3, 0x401921FB54442D18L    # 6.283185307 (2*PI)

    int-to-double v5, p0

    mul-double/2addr v3, v5

    int-to-double v5, v0

    div-double/2addr v3, v5
    # v3-v4 = angularStep

    # scaledAmplitude = amplitude * 32767.0
    const-wide v5, 0x40DFFFC000000000L    # 32767.0

    mul-double/2addr v5, p1
    # v5-v6 = scaledAmplitude

    # Loop: generate samples
    const/16 v12, 0x1194

    const/4 v7, 0x0

    :loop_gen
    if-ge v7, v1, :loop_gen_end

    # angle = angularStep * i
    int-to-double v8, v7

    mul-double/2addr v8, v3

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    # sample = scaledAmplitude * sin(angle)
    mul-double/2addr v8, v5

    double-to-int v8, v8

    # v6 fix: fade envelope to eliminate click
    if-ge v7, v12, :cond_no_fade_in

    mul-int v8, v8, v7

    div-int v8, v8, v12

    goto :cond_fade_done

    :cond_no_fade_in
    sub-int v13, v1, v12

    if-lt v7, v13, :cond_fade_done

    sub-int v13, v1, v7

    add-int/lit8 v13, v13, -0x1

    mul-int v8, v8, v13

    div-int v8, v8, v12

    :cond_fade_done
    int-to-short v8, v8

    # stereo indices
    mul-int/lit8 v9, v7, 0x2

    add-int/lit8 v10, v9, 0x1

    # Write to correct channel based on side
    if-eqz p4, :cond_left

    # Right ear (side=1): left=0, right=sample
    const/4 v11, 0x0

    aput-short v11, v2, v9

    aput-short v8, v2, v10

    goto :goto_next

    :cond_left
    # Left ear (side=0): left=sample, right=0
    aput-short v8, v2, v9

    const/4 v11, 0x0

    aput-short v11, v2, v10

    :goto_next
    add-int/lit8 v7, v7, 0x1

    goto :loop_gen

    :loop_gen_end

    # --- Create AudioTrack ---
    # getMinBufferSize(44100, CHANNEL_OUT_STEREO=12, ENCODING_PCM_16BIT=2)
    const/16 v7, 0xc

    const/4 v8, 0x2

    invoke-static {v0, v7, v8}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v9

    # ourBufferBytes = numSamples * 4
    mul-int/lit8 v10, v1, 0x4

    # finalBufferSize = max(ourBuffer, minBuffer)
    if-ge v10, v9, :cond_buf

    move v10, v9

    :cond_buf

    # Set up sequential registers v3..v9 for AudioTrack constructor
    # AudioTrack(int streamType, int sampleRateInHz, int channelConfig, int audioFormat, int bufferSizeInBytes, int mode)
    new-instance v3, Landroid/media/AudioTrack;

    const/4 v4, 0x3       # STREAM_MUSIC
    move v5, v0            # sampleRate = 44100
    const/16 v6, 0xc      # CHANNEL_OUT_STEREO
    const/4 v7, 0x2       # ENCODING_PCM_16BIT
    move v8, v10           # bufferSizeInBytes
    const/4 v9, 0x0       # MODE_STATIC

    invoke-direct/range {v3 .. v9}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    # Write PCM data
    array-length v4, v2

    const/4 v5, 0x0

    invoke-virtual {v3, v2, v5, v4}, Landroid/media/AudioTrack;->write([SII)I

    # Store track reference (synchronized)
    sget-object v4, Lcom/acecommgroup/aumeoengine/LocalTonePlayer;->lock:Ljava/lang/Object;

    monitor-enter v4

    :try_start_store
    sput-object v3, Lcom/acecommgroup/aumeoengine/LocalTonePlayer;->currentTrack:Landroid/media/AudioTrack;

    monitor-exit v4
    :try_end_store
    .catchall {:try_start_store .. :try_end_store} :catchall_store

    goto :goto_play

    :catchall_store
    move-exception v5

    monitor-exit v4

    throw v5

    :goto_play

    # Play the tone
    :try_start_play
    invoke-virtual {v3}, Landroid/media/AudioTrack;->play()V
    :try_end_play
    .catch Ljava/lang/IllegalStateException; {:try_start_play .. :try_end_play} :catch_play

    goto :goto_done

    :catch_play
    move-exception v4

    const-string v5, "LocalTone"

    const-string v6, "AudioTrack play failed"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_done
    return-void
.end method


# Stop and release the current AudioTrack
.method public static stopTone()V
    .locals 4

    sget-object v0, Lcom/acecommgroup/aumeoengine/LocalTonePlayer;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/acecommgroup/aumeoengine/LocalTonePlayer;->currentTrack:Landroid/media/AudioTrack;

    if-eqz v1, :cond_done

    # Mute before stopping to prevent click
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Landroid/media/AudioTrack;->setStereoVolume(FF)I

    # Brief sleep to let mute take effect before stop
    const-wide/16 v2, 0x14

    :try_start_sleep
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_sleep
    .catch Ljava/lang/InterruptedException; {:try_start_sleep .. :try_end_sleep} :catch_sleep

    :catch_sleep

    # Try to stop (may throw if not initialized/playing)
    :try_start_stop
    invoke-virtual {v1}, Landroid/media/AudioTrack;->stop()V
    :try_end_stop
    .catch Ljava/lang/IllegalStateException; {:try_start_stop .. :try_end_stop} :catch_stop

    goto :goto_release

    :catch_stop
    move-exception v2

    :goto_release
    invoke-virtual {v1}, Landroid/media/AudioTrack;->release()V

    const/4 v1, 0x0

    sput-object v1, Lcom/acecommgroup/aumeoengine/LocalTonePlayer;->currentTrack:Landroid/media/AudioTrack;

    :cond_done
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
