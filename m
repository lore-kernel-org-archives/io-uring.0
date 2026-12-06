Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549709;
	b=W9SBaLACSM7N1ZPsV84VwucZvBvpXiq8kobcxPW1A9+C5DmOxIWy6/6eJFWT8GfyE8aL
	 zZQ+otMEigyKy03etakhiYWYnmmScfxAhOsp6fTuVUpQqBKtCmG4ddxdfy5BOH0tNW6aS
	 q1fzd6ANF++W6OEL0S9vgxTntjkifoTsBNmOyzV5z//ZXPG9vn6s6B2ET329PfGEU26Hc
	 sOHCSW0No/RMzawaL2sybW4ktGvEktbqkrWGmRPfd409VwBLZm459LKqEQYpitjkiKBnH
	 JK3VSBw7paN5JptCvwV72zcCp4AOcRgscrCnbrTSjhHabUyDRrr10rejJioStx8WqeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RQm5MveHNqIljRGEXOEp8PzYhIGzn4PSgniwS+Ybc6o=;
	b=Yth1TJFuocX01KCCWId2PPSN+IWp6gJnMWvXp8UB7tdi7/+oaQSr/J6GRMYfL9ybINYm
	 8pMlCbyTtkw23Tu7OEcoZoDE1IJEwlc/Vq95NJy3q83EUXChxRppE4VF9eNuq8kYFMwtf
	 QKl0qfJGBx1ievh2NkSroct+ELLmHaHiNcadaqzC0YjiMnMnkTxq+o86dUxQCm0nKOX6C
	 vcLc3NXV/6GG6OtPXWYM2vajijbXltNTo/6mi8zKj1py4AlT5PkKaMmDkLEyNZgpP+k7W
	 9Ig1iDoeyrNj+Oe6St7z1Z/u1KIsvcD/T2A2WYuJDtvVyRrGCyFUABbMfsTqHwM6ITw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8kgFLjy;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBF5606A33F
	for <io-uring@vger.kernel.org>; Sun,  6 Dec 2026 09:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BBF5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8kgFLjy
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387504e1934so2492494eec.1
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 01:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549707; x=1797154507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RQm5MveHNqIljRGEXOEp8PzYhIGzn4PSgniwS+Ybc6o=;
        b=W8kgFLjyNmlwwRW3Kt6TyJlc5yg+TK2RReAn4hSrh+dFIjRvZs922M9WW3azvucEWL
         FAzcBLZcLqXziUugFWnFeCLc3PEZ368F0t2aoH1UqpeWWumlZI+E3TUj+7VfuD9Ag1Hd
         yDW6V1GNamEzFEaO5yMknBEhGSbrygeYuGz7azNyX7tWk7M4/uKU725yU9HcnVX7027i
         5mweUEFfLJ7bMMcHNCNygl57ty8uQFmLToPpbZzt5pRdan1fjToI3PpeIelWQddGFs03
         cDExrhQoI4hy0+SRKkJcezm3K3MsQjnVhb58LUfXbeMPaTdK3m02/+pXa2PuogxctnXm
         zcpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549707; x=1797154507;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RQm5MveHNqIljRGEXOEp8PzYhIGzn4PSgniwS+Ybc6o=;
        b=D3GlkrsLfmic0U+MwoXPHo5Q7GprwA4uChUNti44e0TX0SoaLoVIHcafOcNUvMcQj8
         HT7kn68GwYxSXVuM0oBWSioD8HAUdkSxColN7iUHWPWggwj7FYhfxIKaWsDyW3CO9iV0
         6+Qz6YO9ekq0VlTid79nGJJ0DraQfCDyozmpQ1bdsQ8APLpOuXlmayvVu9ZSzBafu8/3
         TOireaTRVCMotIADlQ6g1/KpXwevWOiQ9aoh41obHtp8SeGNVXUN8jfDRPHgA568EOw7
         /fAugfY1IRvHiVqQXn567KPicRK6+NyVtTG5rF5RTnEluaEm52DB7TiJBuUAMc8B0S4U
         zk6w==
X-Forwarded-Encrypted: i=1; AL+hErFPnC2PJHq1hgsbMcVKnVaLhtmtL4Xg9Bsw+ZEdI6C3PFwTpZZgGDv99iJ4fnSyq9z3tRdRqSGG4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHwWqcX0gnq/PIbI3Pw7I5OHg5UYXBp4+xNhXouDdBtiTPVILJX
	zBnPlrYVFUCkJHuizfiABA3yyuz9/w1mUwQ54fxl8oWscuRHyDED+7ry
X-Gm-Gg: AZFdTZd8BjyP0XGhCUO+gcu1z/4mwsgzoqNiBKGDZmTWYUT8Y5ZL6RUpHDpkw6fl+pA
	cgO/zT6mg9GhuWtRW87IhyD95IHCBNmZy4xDd/6NlYTKgsQBk/p5fEG9cI+PWhCUFIhuvFhHKlA
	y/NTWoPepXyVnSyhcZGnrjy1q1LRffubCpGrK2Xg/uIk+IkfubCoAbYp/JZwnoDf3PiueOS/ZeP
	/1K0JCmY0+ONnTTWQMV7J2Cm64SqJD13eUfSAB4/h5Nto5B6IZ3IjD330b1tNU0wC0IFIOSGmGp
	/jwAo6/dSXlTJAlhJQ2RId/p6YAhKJxUj2yzadGFuaBEoHh65xgrSSTbaP/TvnsTl9QJG+Odylb
	SmHguMo4PS6IcIO792PnxL3zZoYOeY66PMBfZfEWXgbePXsO1rSsjDNaGYPGj7J1SKJbEqBrwzP
	BtGN9unagGQPIBo9C6s1P6fIMjBCE7KXAShcCFavLia+wo0KqF9juZuc3s0kt7O5YyY/O1QieKw
	hUHiemXwvP6opSmY7KV/X0e/fdIShcfKkD8M5SSYhbxMnFYxGG5aEBy3fxsZRwcCqwUov8hQZR9
	7i+kbzOm+oSNUpnSQdTWAGODDdLNaNMIX4VElAErHp+PjStS8EB5g1C++iaW7bD1cQ==
X-Received: by 2002:a05:693c:885c:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-387521659femr7234631eec.20.1796549707067;
        Sun, 06 Dec 2026 01:35:07 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm29428516eec.13.2026.12.06.01.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:35:06 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Andres Berbescu <aberbescu@gmail.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
Date: Sun,  6 Dec 2026 09:35:02 +0000
Message-ID: <20261206093502.2059824-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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
---
Tested on for-7.5/io_uring in a KVM guest, as an unprivileged user, with
one buffer of 0x1000, 0x7fffffff, 0x80000000 or 0xffffffff bytes in the
ring and two requests with a length of 0: reads of a tmpfs file on a
plain and on an incremental ring, and recvs on a plain ring, each with
and without IOSQE_ASYNC. Without the patch, 10 of the 24 runs hand the
same buffer out twice or leave the incremental entry unconsumed: all
reads and the recvs with IOSQE_ASYNC at 0x80000000 and 0xffffffff bytes.
With it all 24 pass. The full liburing suite shows no new failures. A
liburing test follows separately.

The clamps in net.c are now redundant but harmless; I left them alone.

The patch applies to 7.4-rc and 7.3.y. 6.12.y and 6.18.y don't have the
access_ok() check that follows the new line; there the line goes right
after "*len = buf_len;".

 io_uring/kbuf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 6e4c119709de..c149d6d9c9dd 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -212,6 +212,8 @@ static struct io_br_sel io_ring_buffer_select(struct io_kiocb *req, size_t *len,
 	buf_len = READ_ONCE(buf->len);
 	if (*len == 0 || *len > buf_len)
 		*len = buf_len;
+	/* ring provided buffers can be up to 4G, the commit takes an int */
+	*len = min_t(size_t, *len, MAX_RW_COUNT);
 	sel.addr = u64_to_user_ptr(READ_ONCE(buf->addr));
 	if (unlikely(!access_ok(sel.addr, *len))) {
 		sel.addr = NULL;

base-commit: 416f1d31a8acea8b45b5da50e78147b83ccf63a8
-- 
2.53.0

