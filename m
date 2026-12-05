Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512399;
	b=Usb41UZnqtbLAcOT4tnFJ36VM5DMbTyOHSmOnUYMXyYJX5O8/mSnVwgM+3R4JBI4SGoQ
	 4tibxO1C4SUsY+cwEtuV3bUUVqiUEOvfKlp+O2GEdfCP2iDf44E17k/XZHMBFltfb4TLh
	 hVI8GKo55SvvmNIYRUyle4l/BgZheubOx7lAfjdMpM2Bvu+lsAaUI7Ewbe4eqnh/VqouI
	 cmFWgED6EkLMPJZwyi9jtrlE0r0qhvy42V6LW2q6Ko30gLcj41EUlCD8UrStehulBoZuA
	 z//Ki9+yxm0jHBd1AMF6hJNikj8gKLQVycX3Lz3aqQGcjRdQdJqzgdzVgIdcYP2M15g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lxSuNcH0ee5zx/3GnMdHNMyHcaDXLfvy2KkRtaiJKLA=;
	b=p7UFGw4im5cetndennJzmvXi/Y10Kg5tOWuvbLhd7EYAMSOGVK44GqFJEIgZt9cOp35a
	 r49/e73RCQJc5NKPdfYNUtN5bHyU6GN12gNWCECoVREvRXStP0RUL5H2fgosfvTBZFRZR
	 uE5jDQxRjGv5jCSOr4ocUJO4N5F84WKK6bAtn2ZXTKQIq/B7kFZIFanP8nBB2sm6kYF+0
	 /KlLjyUFcEhHHGV5pi9YVrti3KCgYAq4y5/CCa3RhY48BUC6qpyz1cI43R+sESiKC3nNg
	 XaLXI47kaht4Mt3aQBiTUnsA5KdS4TAtue+VVB1bxtYJ0XPaQTHrYPtjDDTqF0Ehj9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eKrcTnLX;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E36C606A322
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E36C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eKrcTnLX
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-70b875f6f13so1712057eaf.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:13:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512397; x=1797117197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxSuNcH0ee5zx/3GnMdHNMyHcaDXLfvy2KkRtaiJKLA=;
        b=eKrcTnLXOvh9eOH39HQcKxNJja/Bs+D6wbb41wyNz8+QV/s9Zs3QR7zEGKl+T64ckC
         nQvdvv9a3L8daQJbRUE9+ss3n9G+fbOZFXYNUX3A+5Zp67A9YA3ekm1agYlmMKCvfYGb
         XQOrNFjCSmlNOLSFM+mA1yjLhpr5tB3beH2vqdT8vojoLYbBsr6IyLYSogd2TkWDkUym
         cEHCvug8q/W8m8q67cJTW+xFPhYMvt0OnPfQ/1RXKV5CjaTUsXZU2n6S/sHhrLTrWCM4
         UiqI33Bp3dCSdvNJzDhWerjC2CW18PdWTzFvMSVOJ0Ai/rCUKwWdZEaGetOF77IBhUJ/
         7MZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512397; x=1797117197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxSuNcH0ee5zx/3GnMdHNMyHcaDXLfvy2KkRtaiJKLA=;
        b=de/SbYPHJsB1I+Hi6aTX8XwlxVOR1PaVbYccmfjAOHov+Y1D/hr9ggAg63XvGlEH8W
         C9zTEqy68hWf//qZUjLniCnYKCTFH4vKgPrVasrA9I0tzAD+/RR5AkU8we105mEfNy60
         8j2cT/3dd7BHk9VTGRy6Njl6IYdi/8e628jQFd3qSK9/CrJdmM70Pid5BZbDedxQvsM1
         Un7xr4pBlx6Zk4bkLFNwmM7s85rK4udijRW+Dy4Sf6N6tJd1yFsoxGT/nK5F4sPnIMkn
         WQjxcjdrWNucedvJ87ovk7ln01lYEqpdN8R7s4RO+QafJJ82igUUcdvyIb8Q3Q+yosZG
         qD5A==
X-Gm-Message-State: APuU4Z8VWpr0OhEpNjCjsAWld9rTgmBJGeyzoI1ka9NVXPRL+jGN1bDa
	zzkKCBtnCnFYc07OgTnN9KP1kz0jFAVjtOUfZzLQyUEFzA4xZrZ0QZQfI1lvyysrH7k=
X-Gm-Gg: AZFdTZfoMdR5xJaWj2jqT7O/FD4CYPXhx11KEB2oBZmLs0AUDi6MN9wO5Hqfhm75q+W
	OoT3sUAhQIAXvQ4TzaOznCXREoMJZ4ksFkr5AUYqm4aukF6qGya1M3X2SqYtY6zlNpdtgJiEL7F
	DgPTYk/+ghieW/a51+vJxdEpm/Wd73WVBjHS2yFaRAc9Q9XiP6ok+S30lvuqwLbpD4tY+9B/ZMM
	o4PAGRfr1YTiNyhaXxbr929JXxHTGNDZ2q/YKOl3bkinEZqAYO5PW+0cp+ed8XNOxgakPnEPwOD
	Yq/o94lZKHA4K73wjSYHA6rWo8hwjGopvQ8m2+lOrS81tcSFWYZFPppWK0D1GAe3vOvlDxaKC77
	dfqfJ5/CdREywNLlLp2o6diaPTzHLFlfs4gYjGQaf3QnwzP2nH8SwXNWziVOO06+s3LZ9ulKfkO
	bXWs79uM2ZNTRPU12kQ7CPmlIQZfuenJY8kuNiAVfkoOjKwoRBEs2hqRHCHeuHzR5brhxGgCCZg
	k8/y4P6Ci56mMU7ztS1R2xwbcTKGTUa5lluR5VgNJ2hwBCHhEjdUi8I0z0tz7YA+TKR2MEBuG29
	BNYSMgCwYt06fXpWbsrc/blqLwdaPWvKr/bmzdXoExClSvsp/xjdhcz7i6ENFlSBx/PcxIwEDiZ
	4B8G8R82Uv+Yap2kLK+onkRwvZpZgtbRoEPXi8lDu4rHHsddJ1WWeaa3zxQ==
X-Received: by 2002:a05:6820:a508:10b0:71a:ff98:1734 with SMTP id 006d021491bc7-71bf20673b4mr3751841eaf.45.1796512397534;
        Sat, 05 Dec 2026 15:13:17 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 05/15] io_uring/filetable: don't install O_PATH files
Date: Sat,  5 Dec 2026 23:12:55 +0000
Message-ID: <20261205231305.4158103-6-axboe@kernel.dk>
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

From: Chris Mason <mason@kernel.org>

Commit e49d115878796b7b7f77f821d67b7b2f7ccaf400 upstream.

IORING_OP_FADVISE with POSIX_FADV_WILLNEED on a fixed file that was
opened with O_PATH can dereference a NULL pointer in the readahead code
of the filesystem.

The opcode handlers are written like the system calls that they mirror,
which get their file from fdget() and so never see an O_PATH file.
io_uring has to keep that true for req->file. io_file_get_normal() does,
with fget(). io_file_get_fixed() checks nothing, so a fixed file table
must never hold an O_PATH file. The register and update paths take their
files from fget(). But a direct open, IORING_OP_OPENAT or
IORING_OP_OPENAT2 with sqe->file_index set, installs the file that
do_file_open() returns, and io_install_fixed_file() refuses nothing but
io_uring files.

With O_PATH, do_dentry_open() returns before it calls ->open(), so
file->private_data stays NULL. generic_fadvise() has no check of its own
and starts readahead with that file, and fuse_send_readpages(), for one,
dereferences file->private_data.

The fix used here is to refuse O_PATH files in io_install_fixed_file()
as well, so that a direct open gives what an open followed by a register
gives.

A direct open with O_PATH now fails with -EBADF. Until now the slot
could be turned into a descriptor with IORING_OP_FIXED_FD_INSTALL,
passed to another ring with IORING_MSG_SEND_FD, and used with
IORING_OP_FGETXATTR and IORING_OP_FSETXATTR. No program that does so is
known, and a fixed file can't serve as the directory of a lookup.

Fixes: b9445598d8c6 ("io_uring: openat directly into fixed fd table")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/filetable.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/filetable.c b/io_uring/filetable.c
index cb1838c9fc37..f547ab1193b1 100644
--- a/io_uring/filetable.c
+++ b/io_uring/filetable.c
@@ -67,6 +67,9 @@ static int io_install_fixed_file(struct io_ring_ctx *ctx, struct file *file,
 
 	if (io_is_uring_fops(file))
 		return -EBADF;
+	/* Registered files come from fget(), which refuses these too */
+	if (file->f_mode & FMODE_PATH)
+		return -EBADF;
 	if (!ctx->file_table.data.nr)
 		return -ENXIO;
 	if (slot_index >= ctx->file_table.data.nr)
-- 
2.55.0

