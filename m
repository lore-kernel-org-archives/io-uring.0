Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254888;
	b=jinHmxPD4/yudbgjoOjrFfJsi8Wu8ldmlqY//RKBOhoJ8JMZ4ZzApwsATZjJm0svFgXo
	 EUxpJ3T2/7z9p/FNK46o/KOJ8Z1WwHzcI5B3QShRwMrmq4ObQ5LS4FXPu29xcPrnmzjXS
	 7poxIih340fbFQVfCYDqTlYRC1gqj7XQ2LTQsbNG3kTwUbiwGtDDGUFumGkJq5n/2+gZI
	 7JmrsEfgblaqeEy5+SbI6vcUAw2XL7veQ68Lgpb7mEV+E6r8c3Egvxl6dwhFFPn8LxAAN
	 HMB0PFJEY2ke8cr5LIEukyVMP6uLnGNvj09vYKvH3wsfcIY6v4Kak2D60n35i4h94Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VY2df8qQdMALAyGZpVJNa8lj27v00iX1BdvSFY3KiC4=;
	b=mUk2rjhXXLG7rqr9wnYrZa5/dAOIXLqLOeLzJqQDqnl28+GcL+Vgoh1vyG36aD1Ccp3I
	 GzKXrKqbXBMYCUsSbfkcin6j9hk4SNWPysgscrB6qdxlLdVMW3xCv0sASpBu/l4Aku5b6
	 C5/yLKlCyCEvpKnhkpoYtGa2J2mIrPXZedh1+6aaQ9NkQ/1DXUnyRi6RjTpgh8Fm//vgj
	 Q4/wbcKcw+iMRsWycG06twEuahgdy6uFy4tOqdujfaEbrek19nk3R4aAQSBYnQZ4+K8kg
	 vtliYZW4/HEs/3hR0X4q2IHJLXdqV09PbL/8OgzhkbsbVNJkHwcWogYwvyYS/JgQgRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="u/s9Ha7Z";
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319D7606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=u/s9Ha7Z
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-865be8e64d5so2452856a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254887; x=1798859687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VY2df8qQdMALAyGZpVJNa8lj27v00iX1BdvSFY3KiC4=;
        b=u/s9Ha7ZEzlKx5aXOF+OrxrCldIXp/g2tapr68gMSWNAUTD5Ld13R0e5SGzuHzvd3j
         qTED4MCHCvuwujof0zNdC52ywE9p560rAwcIQnLMtQd9xCtDio7QMVNFx73Xr77YGuat
         ExIJ29P6xhZeithrrNWKhnipgHQ6xe6x6JvatQ5YPo94MHIe9AVWc/6HiDMKJJ2MFmDI
         qT/Hh2cgq6gJFHtFzFuo7amq9NdAyP3K1lQt1VqAzeWQqwFvJwP1NxDfJnnnESb5MXi2
         sfKIcCYbuQTVGBHch5woRm8sxtaCrXMNvIHzuATf61ZPkdAeK1b4fvgmtm1Rd+NfcxMP
         HQbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254887; x=1798859687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VY2df8qQdMALAyGZpVJNa8lj27v00iX1BdvSFY3KiC4=;
        b=TojnfbH9iReLNjK77Kne8cqL5MRapimvCTpT6NFqpqyX7DNhXCus1Yt7TqlSheBuCS
         XiJejS036gwMbIXY7gevMC7i6BRO4x1n2MpWcmVviRCBxatNzHIY57p6RycdDT8MDHS/
         td5dxrAuxt1LwDUWKLwywM1Gtk6Bv8RJS3tMge1YUXv30jU0QvNG/qZJXVzLM6J+4+Mx
         aYmGHSkvDC9kkYJRaqcOFQwRXuwji4aUT51F2LyrWbqJ5pOBLZbJbDlmnZ2H3xSqYBpl
         DzUaLitP1hQtv+ZWUj03bhij5XOcktpZW7JvS+w7pFOBLCO7T6YaByde985GIuG7xMPp
         wT5A==
X-Gm-Message-State: AB4q+uEXfLJOrP4cx4gekMuxEndIsRuZ4sBxIcaQEsbp9oImsKKfZDQ0
	xgUbvDwZDK7H1Q+LfojO+5ARHY7+//lUCjDgOCGFciJYkA7dHJDD5acxH6DNYLkVxcu9upjbObL
	Rc/VzRFw=
X-Gm-Gg: AZFdTZcDcnAFPmKoPzB+3f2P4hv+A2LT5KI7cjuIb4tVR0+Hu4Dp7ncSMbe/WrTWWA/
	m5acWnzkw44sKoQROaQ31nxf573OLc+qy2SdiUS3pP3s8gTQq5URYrco9ElmkpAZ7AkVf9Fdkrq
	GcH0IH/1JW0NkN5xqfKyQS0+8Md3KrccW2qqT80vo5DXTgZkWi23y+kA8BGYesdQcCLO2xCzFwT
	OTK/VoEJFGNr6UYnnmJjI/pIaCOI3+h5Pxc2hNCwV0So77WcYhur36pFFWltgnFJ+Jbc/a9qVIz
	X2Q21uHSyPGfBCmBTikJq1fclNPJKOSABIw1oUzEJwP5BvPrSfBoipaX16q1Ts0Q2fFFdL9QUaN
	F0vbyFA5fhQ0eVm+Ed2nHhCG/Kd7hl2n/mAEaxr7wd8bVSX3JI+Y+m/CXEXzA3yx8MJua/5h6k2
	Jx6P2bi8lZ9jrqqsOLst8kPmxuSvMnWHBxG8S0kyI+1vkHUg9xhoxxz79QNpec/V/GDQ2WUsGoM
	qmMz+MGjZVBGR6RANBOyD4EVyas1UO2qISkv4h3WV01c4qg981oIce/SNtwj3sRsr+LI+UAXBZQ
	91t9v//vI6KSZ723L3IOoEodN0mZljvkrFO8q9cs2NQsFs43YPlfC6YlkWFWnF7XcqxQXK19CB8
	0mEOttiUrk187bQbpDH+ABQTsfQCHh/TsExzOwMScB/kjIbI6QzNzz3YcJQ==
X-Received: by 2002:a05:6830:640f:b0:866:86a6:3b53 with SMTP id 46e09a7af769-86686a63e5dmr10356878a34.15.1798254887194;
        Fri, 25 Dec 2026 19:14:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 05/21] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
Date: Sat, 26 Dec 2026 03:14:17 +0000
Message-ID: <20261226031434.3144574-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

Commit b6fc5e287c18cd1c9b5480c76dd0c6f44d0dee6e upstream.

io_ring_buffer_select() can select a length of 2G or more: ring entries
have a 32-bit length, and a request length of 0 takes the whole entry.
When the buffer is committed right away, for a file that can't be polled
or from io-wq, io_kbuf_commit() takes that length as a negative int. It
then clears REQ_F_BUFFERS_COMMIT without moving the ring head, and the
next selection hands out the same buffer again. With one 0x80000000-byte
buffer in the ring, two reads of a tmpfs file with a length of 0 both
get the same buffer ID.

The recv and recvmsg paths clamp the length only after the selection,
which doesn't help a recv from io-wq. Clamp it to MAX_RW_COUNT in
io_ring_buffer_select() instead, as io_ring_buffers_peek() already does.
An incremental entry longer than MAX_RW_COUNT is then consumed
MAX_RW_COUNT at a time by an early commit, as io_buffers_select() does
for sends.

Found by Andres Berbescu with AI assistance; fixed and tested by Claude
Code, I handled the review process.

Suggested-by: Andres Berbescu <aberbescu@gmail.com>
Reported-by: Andres Berbescu <aberbescu@gmail.com>
Closes: https://lore.kernel.org/io-uring/CAAOipkZW2sfxsnbXemEdxENHr4a0rKOBGPkUn44xsNbmarZpBw@mail.gmail.com/
Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261206093502.2059824-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/kbuf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 78d29008919a..1ee021497107 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -211,6 +211,8 @@ static struct io_br_sel io_ring_buffer_select(struct io_kiocb *req, size_t *len,
 	buf_len = READ_ONCE(buf->len);
 	if (*len == 0 || *len > buf_len)
 		*len = buf_len;
+	/* ring provided buffers can be up to 4G, the commit takes an int */
+	*len = min_t(size_t, *len, MAX_RW_COUNT);
 	sel.addr = u64_to_user_ptr(READ_ONCE(buf->addr));
 	if (unlikely(!access_ok(sel.addr, *len))) {
 		sel.addr = NULL;
-- 
2.55.0

