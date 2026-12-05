Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512407;
	b=CiuF36+h5p56dP/iBMqOTbxxFQdKJgJVpBvdKGwGS0vAYn9K78QaW3lSGxf12k6PmbLk
	 y4nmBXYg8dvvzLTvsgFiX02i9imyRJ4SIKzqc6EmhBBkG88C4GbxhyUmlVbRupdsijZ4r
	 c3HouQWN/uPbhZIK2PWdYFxiZxIKNRJ1DquSltJbsHycQ2mru403oXSXTaQCy8BUtO6RY
	 2nRZjMSL+Y+f9Jb9C6+n2anoDaI9VcrJrMdXLSFCp2Tya0O9g/RPNMhh8hlXcGCiq9X4N
	 ozf0xW8RMnqrkVhPcuz8lRgsFVQKa6IP0e4PDqRP8QV+o5Ec6vUg2cNjLIukewwd33w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vr14ET77NgCheWpaVbCAmlaIFemyk4NTNfh2tLTJf6A=;
	b=EUHz2EFzTn+Psng+fny/hF8UGq7nzXoS9bRDrtyq46xKRK5a5iXk3rZiwyyZL/MiCdju
	 Z+w5oSMhS7ySvJfCVO1rG6GoHw7RED3Fg/FM59+/NWYHVc1PBI5XpUrQ+tinyA8WNJUiT
	 Ywbc+oKxCL6x5Shq3X2eZrU7ql6qpdB699bGW7D2lYBz3Jo+9q9XgO0i1s2MNjkpJtsVK
	 pl41uY50dxLp8w7uGEY9tUd7a6FxYiPBU+rddcw7Fd/cspiRu8iouqp7qMLWVGGGpkJ6q
	 kFNAPXt+NDw3r+CDkIX5Fm0YNhWEUhuNYhGBkj7zOjCOdyAA5zzeAsQdoyLrieWE8tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rjALWU4h;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4572E606A31F
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4572E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rjALWU4h
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86156cf8a7eso2449346a34.1
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512406; x=1797117206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vr14ET77NgCheWpaVbCAmlaIFemyk4NTNfh2tLTJf6A=;
        b=rjALWU4hsva8ByvyirDyhxm8cl79YWNV65+MxMaB4rDANVdivNyZhGVwvOXR3q+5tz
         h8+vNi87GXbFRJyMm64vEa9ybxo3vc/dAEyRZx1ZaO7zrZnjV/gLzOpplQ11PKO79kR/
         ExXJBCXo8L5bMR/E1MgoZGOmMnpqI/m47A/KJbx3vSddIoywr+wg0qw+4H49+Ojfwwh0
         2Zsh6q8xnWq45TdMdiptfdhylAJr+zJKs7aON0nqJP4+L3i94IfDYVPLZjgs6EFpLQaj
         NWiENa0PFREmhj4utlR/OEn1sTFlBDlTLVjoHb+j3gElbaEV/ZKsbyS0q1zI76KEtDWY
         Fmeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512406; x=1797117206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vr14ET77NgCheWpaVbCAmlaIFemyk4NTNfh2tLTJf6A=;
        b=V0dAVJOf3XpUsGE3TzHbkz4LDYv3yp/2/eRIoL2V8EzkBwCrXPp+ABmmz0whhe8APR
         79TUko4Owmrt3b4tH8larA4XOz7cHE9ObmzI/gQmiSTFcdGtl9248Xi7xS3fUzrdgtBh
         d1wcgM3lczOG7AqjMKGV747UB5/IOcWWhncwd3OkL2sudn2AvH/1/Y3tpWga0mtZK7Ql
         K+mhw1feKUTzLtru8hlHcvfL0/sQ2RDIFOPuLWR57L7V1dy8iRAD2+MdGlaXh7Tb95J4
         0/0W2v9dJ1a1LyyTOOIdqBrOxqECSDCsWL1YPqoyeckn0NmB/EQUDHOUHaGiPVjgqXXq
         3SIQ==
X-Gm-Message-State: APuU4Z9vb0sXW/UCIW2GrRZXjtGTiBaomp+paI/U9tQxHkvuNGAxQyiI
	NOeew7LHrKyPFXudw4hrzvsJsBu/g5XG4ymnMNezOe/aeM4EkFDv825WBvAOZgSm45A=
X-Gm-Gg: AZFdTZdDaUcJYy7j4YyB4z91aDk1Vkaej/sFsau5j4SXUiupchteQvczAihReLuNFRE
	ppGwI1fXL4U62i9W6YCr7EGiXPA1ZA0ae23ry0EMmyY1NkSMXURrqE71qhc/9NLHepKpHa9J7iG
	Rviqw13fpk55TZkH5XWLWuRqrXwH30CwoUv65O9RWW3s65tuXuob/5XolQqqjPRQBmjfI1sfhE+
	RghdfJDNWLcKdZcL61oAgipfQTbO3Ze+3ocBvktZXosLvQJE/Eqn6EnLpBAlycWJNTUM+gJYe6D
	zwgUQqbQj3cB/Cs7sH6jkNjaRmsPV1n7c3LKrIEsMOm9/keoVkDK4hOVkjj16Ds9P+05rA3wGH4
	rs4kMiKhnm6x6Zq/z744rvI1U1XNo4Qp1ZaV+5ynvS3EN52/uT+xBJivGPBwipBSsVFiPaA56RU
	gh4lf6eqnccxSC58ydgNYco+BO6fIXOBg6xvwRtpNJCtM8WuuC9TLXmvNN/6baP0jpM3dpCsjs6
	KUmWFF9HZ4PKrArGVONdzQk57Ap0aVoHaHt/sgCp/Z4Bu7wVvIAyy08bEgCl+2oLvnEq13S8u3G
	ZTgK+7CBLKqSnPin/ThQ76OBJMESgTB1a8yXauAAXoGR3sy2P28cxaCFQ9zAP+B4w5s7io4fRJo
	VH9o6ORJl/XNFYOujTN6uKbhPi+cah6+eOdANA2qlcAtkMegBYYSMQpVcxw==
X-Received: by 2002:a05:6830:449f:b0:861:5924:c305 with SMTP id 46e09a7af769-863f89871a1mr5473524a34.3.1796512406282;
        Sat, 05 Dec 2026 15:13:26 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:25 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 10/15] io_uring/openclose: allow an empty path with O_EMPTYPATH
Date: Sat,  5 Dec 2026 23:13:00 +0000
Message-ID: <20261205231305.4158103-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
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

From: Hengyu Liang <hengyul@cs.unc.edu>

Commit 080434cbb0e9bf03e83f35ebc1cb339546ff6e1a upstream.

Commit 31cf44efa6df ("vfs: add O_EMPTYPATH to openat(2)/openat2(2)")
made build_open_flags() accept O_EMPTYPATH and turn it into
LOOKUP_EMPTY, so that openat(fd, "", O_EMPTYPATH) reopens the file
behind fd.

However, io_uring also uses build_open_flags(), but __io_openat_prep()
still copies the name with delayed_getname(), which rejects an empty
name with -ENOENT. As of now, IORING_OP_OPENAT and IORING_OP_OPENAT2
accept O_EMPTYPATH, but fail on the empty path this flag is meant for.

Before 31cf44efa6df, both calls fail: it prints "openat: -1" and
"IORING_OP_OPENAT: -2". After that commit (v7.2), the result is:

    openat: 4
    IORING_OP_OPENAT: -2

Copy the name with delayed_getname_uflags() and AT_EMPTY_PATH when
O_EMPTYPATH is set, as io_uring's statx already does for AT_EMPTY_PATH.

Fixes: 31cf44efa6df ("vfs: add O_EMPTYPATH to openat(2)/openat2(2)")
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Link: https://patch.msgid.link/20261125180817.3682397-1-hengyul@cs.unc.edu
Reviewed-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/openclose.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/io_uring/openclose.c b/io_uring/openclose.c
index 24cf3ce2e2bc..29fe31f16a2b 100644
--- a/io_uring/openclose.c
+++ b/io_uring/openclose.c
@@ -54,6 +54,7 @@ static int __io_openat_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe
 {
 	struct io_open *open = io_kiocb_to_cmd(req, struct io_open);
 	const char __user *fname;
+	int uflags = 0;
 	int ret;
 
 	if (unlikely(sqe->buf_index))
@@ -67,7 +68,9 @@ static int __io_openat_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe
 
 	open->dfd = READ_ONCE(sqe->fd);
 	fname = u64_to_user_ptr(READ_ONCE(sqe->addr));
-	ret = delayed_getname(&open->filename, fname);
+	if (open->how.flags & O_EMPTYPATH)
+		uflags = AT_EMPTY_PATH;
+	ret = delayed_getname_uflags(&open->filename, fname, uflags);
 	if (unlikely(ret))
 		return ret;
 	req->flags |= REQ_F_NEED_CLEANUP;
-- 
2.55.0

