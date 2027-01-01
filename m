Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833773;
	b=3MycGUP08prLvh6osUI2XncEYlyR+eO9HGrbqZAYHQEhC/lDvIpuIDgYKXyheG3ZtPN/
	 /LNcjpKHfCQ1tAHDJGZNPk+lX12jP+acyzwyXIzYy4o/Hzwchw8OygGoIoP1kD1yDwJ46
	 d3YFdXKEbt4BQxnpUJV00hDzhidbs9zBrpV64EXIV6VPHFD/wGYykqU0dtTuDRx/BlQ2B
	 8+l8HVqmzXPAA4TuQbDIH+Lwt9vAoXMRcnmelYGg4VRMDViyfS7AFhJZfKLs82J6IgTQt
	 ZXMsOm/FwMufn185+T+15crWhU3vIm1/SLPlTz6zOKQCoxFkjUDitQE8eu5q/uKafAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wBG/6hlpIChUxx4orZztkMUZzH556PGkOcmSfeKBdWQ=;
	b=aiAOguXb3XQsJuTF1/D/NVHmsriji8TtKVODV1crla1TqOfxQ+SFLHJy7q6gV+EGRkVi
	 sMCdCUyp71gNEY17DYQgbhbvNxz500Rl+V7wo2Tc2Ol+UduSI2d2aKhWwZEhezR0YKD0q
	 Ma6NBUra4dUnl8GV7TUjmSvftMys/Ml6u5/RSkKGmHbllzshoB5wKvTCvPRXCjO6x6PYd
	 ewCSJ9WL1gp4sdmNpM+L2mEPdx3OQxR9F4EHO75U0wX2BJNRQO4f8sZM2/GCs4pXc9aeZ
	 AbhUnsIhMAOpalh9cyX/ukCO01zkMUDcHmfTsz8RYDDOCrVifnt1BQMVixxs+t/Itfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=POlmFfsi;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F23606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F23606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=POlmFfsi
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-5279dbc0db5so1951951fac.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833772; x=1799438572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBG/6hlpIChUxx4orZztkMUZzH556PGkOcmSfeKBdWQ=;
        b=POlmFfsiNWJ8L5TbOwUiozVjnKP894BgGdoX4vnzUVYS4wExk7Q4+TxlmjM4KABljp
         ObKMnbm+LRI0jBYG1/UuIjluqj3oiaT62+ZupGtSWddLKQMAl8zDKWTbX3WPOL2Sxe1m
         5jGxI+1kTyNV6VulW9Yap7f1r2dyQZdhhLfzzXUYe0qdtLh1BT0euGj9K3kR6HyD+zWa
         Gv/J58x3Jt+uzO3ntKVXQjp6qP1sUsbYanzmnXaHMFzNuNokR6E8nIHrWB+euesDpEfY
         lYZd/DKWCTg6By5BsiF8Tkw8f44wcoW0xiZAV6l9IID0jHltjelCFzmFLKo2MMgUxBCu
         E6gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833772; x=1799438572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wBG/6hlpIChUxx4orZztkMUZzH556PGkOcmSfeKBdWQ=;
        b=rQsEnSe7oxnsZ5+495Kr9UAdT8QXy0+607OF/mc9m0MPefacmMBOb2x0UwhkIJUBmM
         vAFTTtte4QN/weO/6B6KSDqoxrfCRBbZpK7ddRJ2z8ZPq0Kr31sdWj61i20t/412mLHW
         AhqTEXyADR4u5QiB+peJU+tMm+UhcgogU7KthAFljOCtbVZR/lfGvaSnxNDgjMP+TMNd
         y8pgH/oC2GbSFf9lwKyf2xhjx/0R2qxVvin3LxtXkGN8xopqBpL4Rfd7hgzeHVQ953AO
         ZxiKUvv8MhlwWefmithrymHm4kBkzRNT1WCXaQBon5O6mAmXFV3RnD+WGTjJdRLGvHPS
         Rkjw==
X-Gm-Message-State: AB4q+uEgONaINpADG/CIHIHI9d/gX5wz7nVUwJ44zP7VRhdrMtfZcekm
	3w+SYAHzwL+3Ikjzj34mfcY6/8AqmN5CtZMJ0madLdyaIOsXLtJZG/qkgUBwjJX/Tzw=
X-Gm-Gg: AZFdTZfmlh1BDL2g8XUd+TtjoExoYsE9g4eGlqfvcDtt6TK40F++17hYBweprbzr+o5
	g3EAfaJpQ049vMwu1HOyuYHSCX3sg+20zYZIp6p+s6xEMelRALwnUG5ND4Xe1uFDOjHSWmRFcKc
	G34LBPqDlvQdeLBCg9O0VM8qt8kidId3SAtFN5PEawZm3IPjVgXBATWC+ttujdjFfDsOfgmucPY
	BREilRokCyv+dkNl8C88Fk5kxIT23XPVgSpwSAy2BZlape1qVr3E8SehHYI/uZnKlBXr8sBJQwz
	lyvp5J635PRfjsK4//CUmK9EcDBBu0/jpGWVGIrxJ8pM/+eK5bokbjWQcfj6Pl+DQ2xOCxgnAvF
	/+/0/qBxbOB0ZzVXTzAxSMNAUMNGsk0Y4+yv0nEcgbZo8SUyan7QCdNYfr6pzgK1sa+VMuc+rSt
	Vqyvz+6m0exW2jmbaFR3sALln9K7Ig72DGAjA0vY9M9QWciu+4gM0CBXw+oi3ldnJKj6Jg3op6Y
	vFkMGmrpQfgXsENZhWgBscWzvnQd0mImqZ3lmUHZt9VGoVS75KSSWsjhfKZ3mPt/EGEfjztoduz
	xGeiIn86x/VJRtHC+pIZHY9tatUNj8xK+1ALgEZv0zsYOQQDjENwkphYPybrk09OIrENEsNgmxe
	65c21kKBU/7I9LUuCT7IX5Pdad9KJMSGao2sUJZSzoZJBpKRA6orBv1ODg1I=
X-Received: by 2002:a05:6870:670f:b0:50b:28e9:f8a2 with SMTP id 586e51a60fabf-51a71600764mr26618722fac.3.1798833772115;
        Fri, 01 Jan 2027 12:02:52 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:50 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 7/9] io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
Date: Fri,  1 Jan 2027 20:02:33 +0000
Message-ID: <20270101200235.2868480-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200235.2868480-1-axboe@kernel.dk>
References: <20270101200235.2868480-1-axboe@kernel.dk>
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
index 2db7c320b255..1fa65cda4580 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -241,7 +241,7 @@ static int io_sq_thread(void *data)
 {
 	struct io_sq_data *sqd = data;
 	struct io_ring_ctx *ctx;
-	unsigned long timeout = 0;
+	unsigned long timeout = jiffies - 1;
 	char buf[TASK_COMM_LEN];
 	DEFINE_WAIT(wait);
 
-- 
2.55.0

