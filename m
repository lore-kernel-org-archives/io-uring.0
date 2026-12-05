Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512360;
	b=wjJJoD7xsgZbbl2FZvt0KxriarhjlsQnbWibf9VM60PjMuMdhbo8wtW5UVFzg6x1Vuqv
	 pNsK4SY8qp7KmmF49zdSkAyCFrIS7f9cHQHmKdjsxn0vgDHMrHnTGWvN+ipszigrhD7m7
	 pxrXxSmEWZt4xcccErEUDAUuaZTlpUijA8awUnbsq3x0XpPaNLKcenseyU/7ihZy+dRAv
	 Z1NNrU/nobZ1iFHKzGWRf62SycMWDALiSsGSqdMkveEzqe+52+1MgVk2GgQW/fZmxNhJt
	 QSoYLZdvz2cFtm3sj+SoAPA22+26yRgNvWg8yIMNsIjNaeDV7pMN4+AXp8peJryNv6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HSX4ExF14mVsZ47ucDMvMVz2EkG9yFLQwDYHikOjQt8=;
	b=yxccqwsZqN12vtOExIlM8nymPy0ue5Is/muRyqkWeZ5sJ2eKq3WGhXKOv0dBOHANKbIY
	 nBQlKR0IS6dd9aQRGg+MlsbmjrBuYjn/HqiZ/N/dbjZ0igsmyg34nT1YEPie9Pu5bNCY+
	 7sp2rjAKsvZmPH+72Y1s/u4VTUmJ8O5MHZZ0gvZiE3FV12ciXH3MKU/p+jBbdmQlC5GO6
	 hPpJroPtG/2BiHHkBmZkIz9CR4v0fDs/JTScO7/bSZAzqCfeQTQjMT+oDA2jVnrrOSLiZ
	 IRT6SoYxa/jhl/GTsntEniRWNsML8CYOXnhzIhTZ1j3uzmCupkWEpghiIlSDWf4PBSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=QexvuHmf;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4723606A685
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4723606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=QexvuHmf
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-70059e4dab6so1127795eaf.3
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512359; x=1797117159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HSX4ExF14mVsZ47ucDMvMVz2EkG9yFLQwDYHikOjQt8=;
        b=QexvuHmf5b/7wkaXjd39MoLRM1XBvMtraf4effHLe8T55C7iQM7YBqOY/pulaxekMK
         8+Ay81YZE3eDpiz/wkvQ/7c8TRwuKvwfftgUfB0949BEi3CoEcfQPupV3RwMQYUJ6W+l
         wOfQjhANxr0qSFH2B68cApJduS/U1z+Wn3BrB1oUj8m6JqcZ3tG+xDIukIerA2UKcp01
         f81PeQQpjGwimLSzbwpaGT5nOtkWSspAMvTgEWoVQcrIvlSyoXWoCFz6t0YdwuuC2fHV
         uvlzfZrxMOQghriKV+7ibG+Qxr4oaVkkwcBe5RWegTF/cF+CMbaQl4ya/s6R9eVxgemU
         W8kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512359; x=1797117159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HSX4ExF14mVsZ47ucDMvMVz2EkG9yFLQwDYHikOjQt8=;
        b=F9gYK/LB3FlQEoq3/socd0DfloQWinzQ41aqHpmCf7uVbmK5GCfzGYBH56ZuIfzlHj
         6DDV8iN2sb/l5AsfLA2qfcUfqTC+qdUplo0tINKM9abw/hFnbgwZ0fba+cbg//w091Z/
         6rv++NpAtV1jhTiBxg59EdxcZwCZwvFhL4AioohlPJu6c5vnfQavXMsRJho1m8Fas3wB
         Jzr4yS4EPLNa4DmBYTzS4thtefSP+DQVXyGELV2RZAyWSTYdvQ9t4zKKAxYFyzwMRae/
         VxFWfAFnNiFzHTOF8ZkcErkLdHq3vn86kpSnCM5qoazpIiN6EWG3RwmvH7h0glEcGG3P
         otoQ==
X-Gm-Message-State: APuU4Z+7fW0EUPyCJlalDGQ9jCtyISb2EfCgnx+d0a5tCI26C8KNp3hL
	z0iQi+aGQJhVFEvQ38fEvkb/3Uu2Ln0s2KqGXImL9IbQmYQz8taGO0z608wyuADq/4E=
X-Gm-Gg: AZFdTZeldT8++JMTAJkiIBVQXkyaDYCb54i1TWLJmQbVLT2S05+Lb5c63lRMmMVjN+7
	MSRcVmGkIuBo2USrFzd9UcwKRfLMi+6ONhokPDNX8P9DqgBB2KGTmaUdkWds8VOPxTzZm7+hbCk
	bgoohGSpABs78+8DM6avyzSek4WJwb9yhNYnZlIHfoHbpymE48DRTfYP5c2l1iYQBhy11OAqFuM
	PsUBCY6HG77gQQ4oVHSx3el//7/0woLFjg/icdr9BHab/gFyPJyh7mYzNi6/tH+uMGsubbxfhmQ
	94AXfc5GSD33nPBpEtH3XdoLgXfmpNOMU40hgHi+h/dmRJJYHlR70B+Z/qPVoCZZ2NVEhXgVg6h
	utr3GytUiYKMD9a9SoAWB+y9iSON9dTZG1aQV6iKZI8mzYeqY0dun2bV+oAAS/cgGUFFP8Bp/lC
	iGKuyyD9M770YfVzR4hqyzb6ewOIQQq+VqCUoPuqHZILE874qiNRevqDnkx+PDD2vWbG3kaiEin
	UCiMQHaFR5ECF0pxjnvpVh4WVPBasO1zEXduIUA3R7fLJCxyKmuVAxGBcW3/Fgmq9i1+Va/0Z1R
	o0k3hnox/sMiMQQLpF4Is9driJSv/alwQrFVSb3MbtcSszzjYIuvc9GcNABYi7C2gMSWcwEuNNY
	dP+u9VDiX0dQ9I/da+U3H8Mz54VsjVPmmHQV1
X-Received: by 2002:a05:6820:704f:b0:71a:fb85:d07b with SMTP id 006d021491bc7-71bf207bd13mr4404705eaf.54.1796512358679;
        Sat, 05 Dec 2026 15:12:38 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f7dd42a8sm6279788a34.0.2026.12.05.15.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 02/13] io_uring/net: don't copy msg_name on a recvmsg retry
Date: Sat,  5 Dec 2026 23:12:22 +0000
Message-ID: <20261205231233.4140988-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231233.4140988-1-axboe@kernel.dk>
References: <20261205231233.4140988-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Chris Mason <mason@kernel.org>

Commit bbdf19889585f036692a0c77a1402a37cf07c417 upstream.

IORING_OP_RECVMSG with MSG_WAITALL can write past the end of the user's
msg_name buffer, if a partial receive is retried and the source address
is longer than the buffer.

msg_namelen is an in/out field: move_addr_to_user() reads the size of
the buffer from it, and then stores the untruncated length of the
address there. So the size is valid for one call to ____sys_recvmsg()
only. But io_recvmsg() passes the same umsg and uaddr again when it
retries a partial receive, and nothing restores msg_namelen in between:

    msg_namelen = 16, AF_UNIX source address of 110 bytes

                 size read    bytes copied    msg_namelen stored
    receive 1    16           16              110
    receive 2    110          110             110

If the copy in the retry faults, the result of the request lacks the
data that the retry took off the socket. A retry that hits EOF has no
address, so it stores a msg_namelen of 0 while the buffer holds the
address. And an address that is longer than the one before it is
truncated to the length of the one before.

The fix used here is to copy the address out with the first part of the
data only, and to leave msg_name and msg_namelen alone in the retries.

The address is now that of the first part of the data and no longer that
of the last part. The two differ only if the source address changes
within one request: on an unconnected SOCK_SEQPACKET socket that
receives from several peers, or if an AF_UNIX peer binds between two
parts. A program that passes a msg_namelen smaller than its buffer got
the whole address from the second receive on, and now gets the truncated
address, as from recvmsg(2).

The retries also no longer reach audit_sockaddr(), so with an audit rule
for IORING_OP_RECVMSG the event of the retry that completes the request
can lack its SOCKADDR record. The event that keeps the record is that of
the first partial receive, which audit logs as failed with -EAGAIN.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 67a9cf004e13..3705b50673eb 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -899,6 +899,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 		}
 		if (ret > 0 && io_net_retry(sock, flags)) {
 			sr->done_io += ret;
+			/* msg_name and msg_namelen are filled in, leave them */
+			kmsg->uaddr = NULL;
 			io_net_kbuf_recyle(req);
 			return io_setup_async_msg(req, kmsg, issue_flags);
 		}
-- 
2.55.0

