Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833816;
	b=M8KKlcTTzoWNlS8duaROJKK+fheaBEX0jyRgfcFw3uudA7zwq9ChGOIYFMEv0azSBdpJ
	 u7wWeUmf1RpfI6xZO35BH9U5EhIpDeCzB5sGDgcjqr6k1WPV4Gr4t1MZxQT5ny8kt7zJ1
	 a4b+dmOCUTS8XO5wLrUqINJEx3m+hRIn5IayPIigMsTl+1LC1BRAPOINEJgh4xCoYY7LM
	 /L5Vc1UEqnjmJYJbmf7b/CK91k6YziN2+CxGbHPD2un1SX3BS3eJKTmk+fir0Hu96QzcO
	 qas/5i/3Oh1kpohClLA0xyLG3q8cXCtK53DViQngrDVBsCW8z4w0W02QsvzqyJjUU/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mWT7RX6qKPcZqCIOHL7Q3N3VNkUOpXIIdg3Fu4n2p2s=;
	b=rCjU0sdpbAPiKwazZm9mQgGHa9YASsmKsUV8snTh3ayAxG0J3P+hPw6A9tZw5tEjMQcv
	 ZWWsGl3knf6Vv9hiKoPc7FtViwthhujP5AEqaeb+XFxOAWQ8USk8veJYQnEJ83KJSSumg
	 IKiGdfEnOmc+tFOWvjnuwNoyCQ9+bVvYJAmOp91GV2OPzPLmYQXnMtch2Hkn9MJZYgIBJ
	 yhKhy3Ql+35+sJ5avMStS9UfPb3rIcKYOokUH0Yi6TLLyY+L4ypnZl/Vv2PbQVleY3WJ+
	 /AhS+9hkJNIFOKCZiXcZMgI3Bf+FKCSa8YxpbBUCgqOGKTSlwAqyawKq6JPDUAvzkHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FmtX0xfq;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F840606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F840606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FmtX0xfq
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-5864cc3a8beso5558565b6e.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833815; x=1799438615; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mWT7RX6qKPcZqCIOHL7Q3N3VNkUOpXIIdg3Fu4n2p2s=;
        b=FmtX0xfqXk+U9rSPG6dlkNWAwyl8dxQzVPlEkYlPmkBenR9D6mK5pJ9HL5i0SXQDSS
         p0zemFCEzoyxedKwOMe2DsVg8aXgp1+g73cbMs9hnobDrEyVK7kW6ILQ9xudc9Z5dif5
         TYXT6AqQ7Td5MubJyNgoyUoP0FcP1BmsXoDhrjSTC0tE5sth//r6Q53ynjvuwA1FML63
         VjqNqoEh4y8IRlDHzH4dNmCRvJHNPXN/3v1FwFLQhFkc1tuQFleb/BFSdjizGAiWrnuR
         OS16xb3AfNpYT3ZJHjDd4SQ6Wooi4fiiGSJ1YcsXLhN/1TAjgKNcXk2VsIFZhLh4mUhG
         BTQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833815; x=1799438615;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mWT7RX6qKPcZqCIOHL7Q3N3VNkUOpXIIdg3Fu4n2p2s=;
        b=DxG3nTU0a2LF7qmC0KWD/Tf0h16v3DIXugNI5Ha+zCmMh0uO0ZCY46YTlhZGUl/SH7
         Di+MNZC0Sc6/bWSlKKZK0gtDAP9grJCOnsWwxHSm94Md9weSlzYQx1DuQiU0gUS/3dQu
         MeBrHNZo8IEAnM6uf/+mANjmuPVYo+0+GSKcj4fDcT3sOATzGMOAibZirPGUa8t4MY5+
         jxAWS51JbRpnlMoxpRMOre3Xchxxar62iNXbpfl7A3Rm1fOHEkHmBhxyw3Qo/EZQBvJM
         mG5lj5io8WpNzx1w0uWt7oWdLNvSnnuvCcU/dEABMorc7aHCHqtHTSul69z6vL1nzlzR
         uE0Q==
X-Gm-Message-State: AB4q+uHVWZiiO1RXHIZb2rB8+YeKulEdI9T1VrHTV4r7p5kHM+gNMp8y
	PvWyN7Lq/wS+uEKUb2BwKisCbZysH0CerMPMbnVRxKx3rtsgV/HKM7ERqseKFP3pOxWqsPud8nv
	HZ9rHaFY=
X-Gm-Gg: AZFdTZflKc4IBn4S1mbynD5wVVpdd7QVVgBLlPBSzLuYieu8/dYPGcMSvy1OUWOxk8I
	FYgM9Iyw6vz5JbOYjFvT667VeY7TMcZUVJmcsNUhDcb35hZqzrryNwYqn2JTbs1bX5T8uMwlQir
	y8Xdjj5yBLzstj2CYLIe+3NLdySQ0j8vXv4f6pURsClLwIGmSZjNf4Gu5q2fa+InQMwE7BZthAw
	OYB3j3q9e+IPcJENsJvNttgcNPjBO/f24eJQ8icgkoB0O6SwaQBDwNc6s2kXgA3bOpCMnsFqEsi
	XbmXrMQEuoV8QetHBtnJ81hMYxEh9NTvTesKI3KSoZjLPhQDa0KuqDq1y1Djgwd+vAT/f81cRD0
	q2cyQv+Lc2zArje+fxB846Tw8Q+7GsoBtsVer9WZilIabt2Fu4Hu2knQTVIVKgYv85kfG96FA/O
	/xn9Ro3OyxOs9HAPSUz7UqKJLCO/OnwAgeP7AfcUe2F+b3P7r3d4o2s73J99n6U4ob+PA80bDP5
	D3tOf9m6D31ooLE0AXrm9TkzCPNoyw2R9ZDcjc0sQolSNdsyjYC6eP49S9B84pBANp8M0L4AnDP
	kgLUMl2JxbB53sLAmmnLWo7QmNe2fPocErrS17trgUym4ciiMUSLNfL0zCw9YXjLv5CNwUESdDO
	5Oz2avaykI2fDX7Sfv6pim6x5m0iRdfOwiNc+6UNm8GFHA6U6RJ1FdmLFVw==
X-Received: by 2002:a05:6808:3c47:b0:4f4:6421:5efe with SMTP id 5614622812f47-589a2d3d392mr25993917b6e.36.1798833815298;
        Fri, 01 Jan 2027 12:03:35 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 08/10] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
Date: Fri,  1 Jan 2027 20:03:16 +0000
Message-ID: <20270101200318.2874063-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200318.2874063-1-axboe@kernel.dk>
References: <20270101200318.2874063-1-axboe@kernel.dk>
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

From: Ardit Dulemata <a.dulemata@endian.com>

Commit 7608734c1361e30b96e21a0d55cb599f4c7abd6a upstream.

io_sq_thread() starts with timeout = 0 and only sleeps once jiffies is
past it. On 32-bit, jiffies starts 300 seconds before it wraps to 0, so
an unused SQPOLL thread spins until then. Start with jiffies - 1 instead.

Fixes: 7d41e8543d80 ("io_uring: remove indirect ctx into sqo injection")
Cc: stable@vger.kernel.org
Signed-off-by: Ardit Dulemata <a.dulemata@endian.com>
Link: https://patch.msgid.link/20261229-sqpoll-32bit-spin-v2-1-23cecf4eb849@endian.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/sqpoll.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 4c8fbee2c86a..90b3c2ee5370 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -310,7 +310,7 @@ static int io_sq_thread(void *data)
 	struct llist_node *retry_list = NULL;
 	struct io_sq_data *sqd = data;
 	struct io_ring_ctx *ctx;
-	unsigned long timeout = 0;
+	unsigned long timeout = jiffies - 1;
 	char buf[TASK_COMM_LEN];
 	DEFINE_WAIT(wait);
 
-- 
2.55.0

