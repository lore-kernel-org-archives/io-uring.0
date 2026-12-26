Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254983;
	b=OXV/3umRIHFU4xcht5M29OujYDLxNhlfyngAdz424zTNbnfETKjGSTwHoKC1Fjv1iahT
	 ZZRAbwU9MPneC4c0KA0day/ovgMD19JEFkyy9hZr9VA/pxFdkUguUZx1ePQQADbubdpVw
	 QQpKlqLY9xvsHyqYVCP+dGj8xWaRA02tfeCLN06NhjTUoIeRxzTBQUtF75K/B1dTfrW2A
	 lEefipB91sLVrbFH3pJp92UmLaJfZFJ3j/FyoXg6r3UbcElvmUoF+MpLDV87hIDA7TDk/
	 BdwQOgy+c1EmNGOZCjfpcIov09G7wRza2h1XMW83S2TOa/j2ULs4HqPfY96AyWVWUkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RXQLz8RcTjno+PlGm2VsSMRtDZADg4bAetnt3EHn3N8=;
	b=u3fXhjAU02oz0k7UpGPEtV/5LUwGHewa+Ax4U7INeS8CLtuHoaelmFJB5wosdnX3xlrr
	 dc2ASVlxXNR46bLaSw9o3fzeuMT40YnPZF05EtetWj4ggwnOEtPhy6PUrnIaWyRBCujyY
	 AvI6xHKgOpSrJ0mbZ4ecLNvhKJsr7E1/71iEB1zyc817PzzvJAceObKIYZB9baZfwj2hu
	 h95Qfc9Eday4lHDn3T2oMriyaqG1cQQ9Bh+oNEhq5l7IFy0kZ75hA3ug3i4Zjr6M7cKtW
	 8T3WXpUPmbfkA7/dXar6uTRybMfDWLVw4xgsNeDYvFbM3coHCD80jZeODgm3XuynWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zTtigcHE;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E126606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E126606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zTtigcHE
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-865be8e64d5so2453351a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254981; x=1798859781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RXQLz8RcTjno+PlGm2VsSMRtDZADg4bAetnt3EHn3N8=;
        b=zTtigcHEHNzlTcI70U2h8fkBkuVVULU9VLTWco11CQwYCBy4haLQkSgj1qNKzG9jFB
         ivOwKkGYz9GcG9mNtlvU4vkQeHWitYrQm+sQ0MVcSpfgKAE02y1SdDG8B14uFuRfVbCA
         NpcIiH1ndsR3/cH6VJvkvRiPXEe4gID23j94QMmBfNKqOPCqoeznjjip+67pBN5Zutt6
         3Ga7uMv7kcSXizAHUiCoVZisPJtngwtIbuBVeUGkEQg/3WvEfHAsyk96AWZp6hIw1j5+
         3dBnEKbFeuP19jIjiwa7v3DZ5rbhZz2patmDGzlDhd9XPkczfulRNN3n5N1nfbilP4FA
         OHfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254981; x=1798859781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RXQLz8RcTjno+PlGm2VsSMRtDZADg4bAetnt3EHn3N8=;
        b=XuXLIl7kWisqSn26/ajCA3pA68fSBHLKvGYmavip+ZG6tZdFZyogSvJ0d/pEfxeHSl
         o2XR+cL0qXaBaLILOyRgs5ET7GQrkz09R0Xrl9BE0Z8NOdt4KJVjQfFZVDctx/y4DTaW
         mgyKrkmbKmI9I8sobi/AE7l6f0X0aYNmK5G8DJm5hedYX6ZmO1R3ztw19KwI48gd1FnJ
         yPEA1ZsJHlKSK0VBE4yQP0YVsXhC4EJIcoPEQwMAhGgH6dHpew8Zz3R0rIvb64e75R8X
         gcXl+1v9FGNO2WyLm9VrANZwn3z4cUKkgd3HP3ol1FHGfktah/5Ys+y2EqM07VVh3UyE
         ozwQ==
X-Gm-Message-State: AB4q+uHfnH20rCnM0JuL+zSJo/Nm0s4AtgJ0crJqSWuw+qxygDiQgEQ6
	qTg5cNQDKyeN9ooJTApEgQkldFqMJV9yITOyX/XDo9c7zClslPlVuGkhYv4zUo5+0Go=
X-Gm-Gg: AZFdTZe7QhreRYGkh2Fi9OIwnPu/5RtDS/utIssSs0VeaSKThnb9xWwD1W1NKaOucJ8
	6d4zpZOcE9kpy0uBWIa3eHzf1S+Mq5ENJ6WtOmcYWV0Gl6Ai8RlFCoGrdEfczufvAga0J4nt8fU
	dNz8n8/5jvYIIhZdGubD6ToThCxj39GVxSskuN20dNe3vx3t5fTNi1gQlyE7y6oSifLc6mneRnD
	9JFnPwd0PUq/vbpqsu+6IDLPy7uupbnZopDkOQXRksjSU9u8qpJVc1z8c+xkgjb0EZB7kkNex7X
	6qatpMJEDs7lT+Y1fifTEK5SKAVUhroh9i2G9ZdHNbPvshAWZGCIvp08xBrHCATFF8otG+KJSu5
	tCMZ54JNyi9zE4sycMQ3u7HUc6b1Bx+O22YFd+FgMnpFvxVo+BWQ/7sS2RDf49HJmQXxRaWk7yK
	ypWaiEmG0zlJbBkXnqtIVsW9vpo15g6H/shofmN2TM4UONOQQ0KNRvwOqj5pv5qXsuJsiEZtjwx
	ktTdDguLirg1a8MObcIfl1PyxBXbJSg37dxbz5IkcwbnglmsAZ8gdOgyoP2rL5QpFtd6j5bX5bP
	ysBSaGJR8bNApzQXI/N7MMaXnJ9oNaOcoW1NEeMEdv8sAN+GWGoUGN+yCC8+nMCc6ZAEq0rSo01
	x8l/6knvPEh0MmQrPkRi2YoipttbC8InMv/e3tIlfqikcKAzyrrlYF5kbNA==
X-Received: by 2002:a05:6830:680c:b0:866:6ec4:db92 with SMTP id 46e09a7af769-8668407a34cmr11171254a34.30.1798254981380;
        Fri, 25 Dec 2026 19:16:21 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 06/13] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
Date: Sat, 26 Dec 2026 03:16:02 +0000
Message-ID: <20261226031609.3146085-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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
index 22c0da122827..4bc9202eb4a9 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -188,6 +188,8 @@ static struct io_br_sel io_ring_buffer_select(struct io_kiocb *req, size_t *len,
 	buf_len = READ_ONCE(buf->len);
 	if (*len == 0 || *len > buf_len)
 		*len = buf_len;
+	/* ring provided buffers can be up to 4G, the commit takes an int */
+	*len = min_t(size_t, *len, MAX_RW_COUNT);
 	req->flags |= REQ_F_BUFFER_RING | REQ_F_BUFFERS_COMMIT;
 	req->buf_index = READ_ONCE(buf->bid);
 	sel.buf_list = bl;
-- 
2.55.0

