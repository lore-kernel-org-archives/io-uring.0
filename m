Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256563;
	b=lzzyVRPOMImZFPEpXuNzjZK0dQlyiIQA3COFVGQpp+URxWZQXJ6DS8VWWxTYu2KMxQp2
	 kW5O8H88gZ/qXLMfiYoA8zpHP2bUK+SSTbzuDLLxUChd5tpdfCfUOfova1fjvb+w54uH6
	 oUQU5hr0A9js1GLaXrXqAJTaSUtPY+DIN4+YZ1bnIGdvJWhI3UCBsL9BcSNyD6Ii9oGoo
	 DmQQ+xJXFg3lfzebJPZ2CL364cX+N2EyEYsf+EPvuy9qC/4KW1uEfWB+RWsQ/CVEhZ7td
	 55RuGm0szck1ZS+EikRf1T6tdTaPUjiDCWhlsaSQUfIth+Ltt77iqZevym2bJLqCLXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nsrAv6+s0zBCivZOuXa8evue47X7UtGGWAU4+vWvZmg=;
	b=yGTdnD6M2bpbi1j1yhYKv3/8FvwlexbAg1+9sxOu6Wyn3uiFx4tot1/IPyzASN2rBVT7
	 Hg9RNneD6fYvvELhHCdUz8igME5GO1XBjV5UZjfw0Gf5oZPOJXKhBrQp4Mt5zPcbCpRDf
	 yoj0a+cYNYzwCELwIpIH1HUwrv3JzKm0GLTJ3/9kpSLbAmACQz1gErhIBZ6prUX2FcppU
	 078qm5JWknTTOiH7oqCqxayTwiFQtN4UT68tyOO4ShbSzef+lrKi7hDN1IWRrNOqwVeK0
	 ZRjVMYfaPWOIcmCoo5u6K1LESDlra3XvLRXJJp61BtswHPg/SrZSl4Hz0X4leimQHug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JLhoY1Np;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027D8606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027D8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JLhoY1Np
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-866bde3393eso1191189a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256561; x=1798861361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nsrAv6+s0zBCivZOuXa8evue47X7UtGGWAU4+vWvZmg=;
        b=JLhoY1NpAlS22UVdP8micNfZ5hLkvBlvvVKc12TiCVDukfibSHZ60ENnmlfgumfA7C
         o/y1TL9yqg+3cmZr4d5s5LKOgyqPVy+7jzboc5TVXqgPXsgA0wxXhNj1OGlmjZKey3zr
         Q4MWA/MOlju6CWvKqITH6pVo4UQRfLdaFwXjid/qp/jONYNIyUGLiO4MhVDw9HlKiYye
         hOBbcLfL80bL0aoyfQZrbk2XL35xjvDuCDWyv1HKlR4UJvaywWI/ewdMBJilxaa0PJdI
         lHRVLvNjoKSygJgsJd7DrhB0O19r4Ucvuc4nmqbQZpixurDaagRz98IQep7qq2ORZp8N
         NK2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256561; x=1798861361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nsrAv6+s0zBCivZOuXa8evue47X7UtGGWAU4+vWvZmg=;
        b=cJOJG7xlJmm5i3oeue5HPaUZtKjkpXWtfXaHFaVBDtPD3JjpFZ5VYfTpmLrzyp5Bjw
         ev0z+CDzvKQxVx5TOBtZgqtKllc7TBVYy7r6IaMmHAOIyErc/ELMRX+I6WRlNcyiqav7
         hSOCQ5/utYQ1fBKaZE+/y+Paog6bABO3Jk0UbECsmG7CHfbygt1PUlm3zDH75zwCKYgH
         Hm1nLdJR29W/BTatg/vM830mpPIuwM/MwDZ2Fz6uX+H8H99oED+Mt76tv1AFTG4DBJr4
         tS/8V6gop7kpeWMjI0FqNPgNiPa86WZvFdkPC+krvD/ZTPCRGUzEHwP2PTtD3A4wnPz9
         g3Jw==
X-Gm-Message-State: AB4q+uEI0xLm7ihBkE5zx26Iw7D1DzW868LOUagG82i85DJ91J7NIf+r
	gPl3AswlhYQN2QzBrzKw1Bt56QuSYAkaMflOBQv7CkUxbu+di9P920BYAwqoY82sVN9mS4Lqfov
	RhkVh/RU=
X-Gm-Gg: AZFdTZeAMi6eTSN6wbeowG27StrNG1z53oNfVlN8KXi50HWRj6C6IkfsLh7KUQnqqYg
	CXQkGgqsfTx471CZvylL/gy2pWlay3oD2wUb26mKTgiC9vvAhDrIA76bZUX/G0z+C7xmYsoSYf3
	M8nU2wqUM4axk+r49H9K1Sal2Xb/BQMwICroZWi4jOskagGvzJvFfEK0LqD9b910bpcpNAVtDyx
	x4qlwRhdCjzJBWCQtFhObP8y4P3/pH/9EdaY4Juz1AMu6399G80NAdli8wCBfYbjSZ26AJqVHhr
	CqYY5O5iEyth/18Ac18y1uB9uDnY2ltIXBv6K/saSeUaufZiAzTeo3sv4fXIVzULzGpDDM4IuxK
	YgmNWmoMPCtiFSntDWKj7eFCJxYHjjlWdwgt6NhFVyzMsEgajrUX19cn7drkoqOG784JtCbS5uU
	asAB0xnQwzb7sL4FiOJFZpa4de3JmlHfbIQZLJVEfUwVCXFfb8BO1yUByANYyip7qcJUN+Q6pKi
	WOcPM980hADRNGB+br6FoI6WTA9NGGmrv8AkRd0AQMBbAbzgTPJZsh/2B6J8Ggb4kQHULsDDbAF
	O/Jf6UriOzCXBOtKUpYRa60XEwXFomt4gzHfVuvux1N4VDbS+kmyAOrBKDek+7gEd35Pd2p/O1C
	DIQyN+nFSQLp3nPUz7Ews0XPAOgCcrDJX4FMfQmVKq/17nn1SsvmJSjZFfg==
X-Received: by 2002:a05:6830:270b:b0:866:5447:78e5 with SMTP id 46e09a7af769-86683fd9596mr11462449a34.6.1798256561082;
        Fri, 25 Dec 2026 19:42:41 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 03/24] io_uring/fdinfo: don't skip the SQE after a 128-byte one
Date: Sat, 26 Dec 2026 03:42:10 +0000
Message-ID: <20261226034232.3326424-4-axboe@kernel.dk>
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

Commit 16f74d61bdf2293e61a482e9599d4d3f051af579 upstream.

For a 128-byte SQE on an IORING_SETUP_SQE_MIXED ring, the SQ dump in
fdinfo increments both i and sq_head, so it moves on three slots instead
of two. It then skips the next SQE, and the dump goes past the SQ tail.

The i++ was added to stop the dump at the tail, but the sq_head++ that
skipped the second half was kept. Drop it.

Fixes: b59efde9e6c1 ("io_uring/fdinfo: fix SQE_MIXED SQE displaying")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104854.1207958-3-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/fdinfo.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/io_uring/fdinfo.c b/io_uring/fdinfo.c
index 46e64b041360..bd7f80474144 100644
--- a/io_uring/fdinfo.c
+++ b/io_uring/fdinfo.c
@@ -125,7 +125,6 @@ static void __io_uring_show_fdinfo(struct io_ring_ctx *ctx, struct seq_file *m)
 					sq_idx);
 				break;
 			}
-			sq_head++;
 			i++;
 			sqe128 = true;
 		}
-- 
2.55.0

