Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256570;
	b=S0HfGWSrJ82Kvz/u6/zW82rf5Uo0gRpTE3RRtGWDKYqwWTpbqaRtzApMHLdVrd0N81Fz
	 /uSE5xZ00rhQXBZ88jAl0TsuZPDnm0rFZGmOiMgNwYPbW49e2auAWa23rbcS/yWzEmJe1
	 Lm0W8I1lhpkzf4r8PSwh2/4XOg7Mdq8zef2sLpNAUyyvvgWBbFr2Kzhtn6G9aywRdJgd9
	 DwlNCXd4ahUDhKtjEW8ekn4S5XJ8pUvXzOD9cGHh25fV0TU1D1mknYoZgVz0YCd3zlHZZ
	 GkT4ii89KVCHTzuirvfsVvJTmMD1QIfBAJeV2gq5XZTDGXneuJCjPh2S7IM2R6x5HHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mv+qu5E1nK8G9US7tfREtkq4Sm8xSxzCuilnDnSMQGM=;
	b=Oye41T/1axcsegCLanreV1CfIvJOra/Rxm/+ixnCWzjKghPFw6ReSI8fGy2ivYJ+j7gQ
	 IKdPBJ00w5U2l2Y2IcKQ9iQPLw2v90kBG2ENhGRzFGgV9c20vj2xltpr+iJ8S73UlFMLP
	 OP2z8ZiLIVFFvJzv3Y0O8Pd4n8tw2iTc5wEW41qt6al1S7JVcSw7NM+2WUXeBdFg37e41
	 HkYNV2psBpcoyZc2ueKybFpWtvjq/1J3e15avmia4PJVtYaLD/cBuzLSdw9lQuGB00HEi
	 C1YWkuH7ptQkAh8VfhWamYWAR/4ZRkQShSGHONrOmjzvWm5sAaMw4OaUvNBS22XQtOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=je03TOwX;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4233C606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4233C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=je03TOwX
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86662cef137so1967878a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256569; x=1798861369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mv+qu5E1nK8G9US7tfREtkq4Sm8xSxzCuilnDnSMQGM=;
        b=je03TOwXEaaPUaoU0QpR1uwDsdFZg9Okpb1+AuI9s1I/nyPAxU8ZNzgqWsCieKCjR4
         lkQ383KiEh8co94wgb7VeFxFh62rEWkvJESIAWjYwxl5q+7lDm05GmkAkHwAyulPxqR8
         HkVjSVL4h3/0o4TG2gCDIkU5ZsG+vEXUUpP5nRVnmXyWGZZZInxLw2+Wpk4ElUtZDhqe
         cj1P/ulQVdFs0G3V3+ZicsSNjlPph4mc0s47j4VYV47IWJaVYMJhTFOHJT+SjZimrbZf
         BSrcUkfBo+j7XY9y1DAKXxMgfow6Kvit6XAciZ9N9T0nDVrpMXJPAp0yy4rhJ/bzlQAf
         68ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256569; x=1798861369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mv+qu5E1nK8G9US7tfREtkq4Sm8xSxzCuilnDnSMQGM=;
        b=yA5tx5RGVqY9JtjXec2cX7ZAHkYfagSODodUsjceEhiTk60wzKKdrPHZcdLB9HA+5p
         X3r7pSkMvlN/JcbpvkmK/Cfzi+U41N0y0WjuGK8w/zOl9ls4QwOEytrv9yrgLUXUEgZN
         qjMOJMsmk16KraXNMF4viU7Phd9xw/O4EgohyLzgXCTUcvjyqITuPkPI3BUCpFXc27rl
         Je/N1R0OXJVGDPla+nsz/HNki00wP6ai9QTJhPPe1XX34zM+HbNijmLLOvo1bJXs88iU
         nOqNQlNA9LDGnblsIirK7+o56Bxuzh8gSEcULUhY0IgwMbafWfUbjMIL04PLtrUnarOg
         oHow==
X-Gm-Message-State: AB4q+uEDSaowzrx6OAGVPII8mBYfJJrqgObE8xNdjO8fPs7F6ewwt8hc
	HBqYNe0xwSdvZFKvL9c5sLykH0DOtmE4X8Jgiee9JO5z0oolPQbLlk9htNt+hux3Pds=
X-Gm-Gg: AZFdTZfi0jFs0qLfCNoEj31h+M2sdpO/lDP2KIyXuOuTGABn+ibWFvH5Y3OIdFdLSb5
	WZt4Q8xuc0x3KGopkGq1KFIB7sbZiugipKCkXm0dMCvrM3BeIn3GkP56vwecOppeY3NkFlrSGki
	sqcPEYniazC1EyudxADPM118mluNNlhwy86h/Xb04tXv9k5LeUhfPvlqbiYFMSesDgdsPYnLWp8
	sH/jQHaLZdpAxOeiIud+V5kLapPG0GXA+Hr6vIFJKs7+HRU2vj8sao7eYvfdJyYSkp+Mh2nzj5c
	cFNqoQXup706IafChlm4+HPNlpEoNcrkEvQBLEZeoLLMn57DxpxavCtUJ07jPotIv1lWD5cj8bC
	9ANOBLm2qVpKTeVigTBWVyhbnvHfRWC75LcfZDFlE7DPmektRsi+vRXIl/J4YM9o0CHuav4MNxi
	VmUXxA+dT8zVoxpkDOSuf5ochDcHKalZHHM7+A9RDbkgZVq6qgtkR/zoyoYyuEAd13eoM9xwpZL
	NJnAi+H+j9Az5TdvpC5RitQ72GyLe12LCBJ8q7DZEVjqQ2OiOmDQUMqfMXmB2X2+nCNUUTMP7Qa
	hGhLQT4rMqrLlAJ+iY9lgKVt/ofRsUSEudFSKO/QEUiw4FB4WbW8Ypgd/7b302k/cxLtFkFVyPi
	Vc2bziojfWKQCDVxrshXf/RZBXCAQ406bQ3u6hv/NHzMUJ9FcXS0+CZ2b/A==
X-Received: by 2002:a05:6830:449e:b0:866:5cf7:d33c with SMTP id 46e09a7af769-86684095b87mr10884542a34.25.1798256569315;
        Fri, 25 Dec 2026 19:42:49 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 08/24] io_uring/zcrx: check the DMA address alignment of large rx buffers
Date: Sat, 26 Dec 2026 03:42:15 +0000
Message-ID: <20261226034232.3326424-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 84f45d800ab21560491377806de81f9b3a0abcdb upstream.

With rx_buf_len set, io_area_max_shift() checks that every DMA segment
of the area is a multiple of the buffer size, but not that it starts
aligned to it. io_populate_area_dma() cuts niovs from the segment
start, so they all inherit the misalignment. For example, without an
IOMMU, a 1MB user area that starts 64K into a 2MB huge page is a single
segment. It is accepted with an rx_buf_len of 128K, and its niovs are
only 64K aligned. A dma-buf can have the same layout.

Page pool pages of the rx page order are always aligned to their size.
mlx5 relies on that: it maps rx pages with MTT entries of the rx page
size, a mode it uses only for naturally aligned mappings. devmem
rejects such sg entries when binding a dma-buf with a large rx page
size.

Check the segment address too, so a misaligned area fails registration
with -ERANGE, as a misaligned segment length does.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 795663b4d160 ("io_uring/zcrx: implement large rx buffer support")
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261207005157.2228682-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/zcrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index b026e10c5003..6b83a0c5e1a8 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -92,7 +92,7 @@ static int io_area_max_shift(struct io_zcrx_mem *mem)
 	unsigned i;
 
 	for_each_sgtable_dma_sg(sgt, sg, i)
-		shift = min(shift, __ffs(sg_dma_len(sg)));
+		shift = min(shift, __ffs(sg_dma_len(sg) | sg_dma_address(sg)));
 	return shift;
 }
 
-- 
2.55.0

