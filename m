Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275223;
	b=EXmLGsMncKHK5lnfhGW9W4XPeYY8/B64+epFvu+Ql2NOt5IQPkxlkwhqx5IqCYaO2fGS
	 /7sbZfU/bwVIS4MhlYESYYhzo88HD5KNBxmhBEDvgBuVAPpndWKE/EWBt4uzuqC7ivLBc
	 2yQZFR7ifN5S64ILNJIYMd14waMVQP5VJfKKziYrQKY8jRTJPTsN/jTY89AVb3+mXDJ7x
	 mY7q2BrixmwUcJFA3bHOiulslXhjB8Rg/7NWs1KQVHjrsYOkiiBWkizjhJVPH2H6jqOj+
	 gr4oYPwsbqilNaSaPoSP98Xsu2aTTREr5HTCb9KYp/Bw+Q8pFClfsa/Rk7JmkwKe9lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HSWrMwP7J9DxKYtEhkuA9JC0rB60UToIH0WXVzJOW9Q=;
	b=HGiNXh0mqdgv9IFfnxKUJWwb0x7IMBQRV+CwbJ3mCD6H0okytJlpGfAjHrTt9rVjyWb9
	 0QL/05tpP57a0pCJRdnuWhuIHBmKEE6Ol48SqCZJFq6cdEkaKb5FXDJYvp9d7AEkZqk4V
	 I0CJLOkJXWI3zWmagodkpnUd8TO63yICg1CLVHEb1GsRu4Zub3+x+KkaJEcPq9JzACv7f
	 rsn8dO0F66rMmSjdBVmuRnkE5Yd1FuV49XMaYEsdEoGF4FU+rzxmrT9dpZ3zi/GR5a39s
	 ER/ZtEqb86uhbNVIpVEvO2GixoK7rc/RqFofIT5I/hJ4XlgGOnqFHqfPUUYgsvWjuEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMYt6Gli;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7D3606A322
	for <io-uring@vger.kernel.org>; Thu,  3 Dec 2026 05:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F7D3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMYt6Gli
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f05bc71e01so60438835ad.0
        for <io-uring@vger.kernel.org>; Wed, 02 Dec 2026 21:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796275221; x=1796880021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HSWrMwP7J9DxKYtEhkuA9JC0rB60UToIH0WXVzJOW9Q=;
        b=CMYt6GliUm47go+PD9p0UvuU7o2WVeJqboboNzrK+GRLYopqWPLZeuzpHMW6KpBXmJ
         v5H4HHrDvRRUdGjkQlFPD+iTKqHplr57xof80abWu4iIGuLNL2eUX2ZWwflA0sbUb3P/
         VbccBoY4wbW/75PCb5DpRh3g7PIGCQhVviOXslRyVMRNnne/MbEAg5LIuxOMpM7Jd/x5
         p7aDJdDg+RuBxb//kEdKZNN1DgT128Reuk2l4jUu/yuwGLP1m2f7Rz2n5C1s+gXoc4jt
         ovZIQ/aU250rTvyoEErjozOS39A+pYHk1YQz9l6gksZkjxjJrL0BnHC+zQFPDqB7LJpa
         VydA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275221; x=1796880021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HSWrMwP7J9DxKYtEhkuA9JC0rB60UToIH0WXVzJOW9Q=;
        b=uOazMLFf4CY3sKfZI99KdaD0QLtEhL+yoYQyjv8yhmkt5T7hOZmD75LUybvMf+QnFv
         AOmYtu0dxFLMa4rrXH1GSxs/lF4a+qq7g5SVr8g6ot/gegiQYyA4WTsl6ujgAdIBDaSL
         ZZpdGu+OJcgfPEO1S1aI7xrOB1iQvm6lHmTLopSJOaERId6RXPC6gD7dG3APxqxGULXv
         CnP0rRiSEZdfDkeVOmHCDb2QJ8lSpPgsLecZa3MF88mhmA0PoEItiH8nzkcCyc1Gfyvj
         +WhEO6V2SkE07pTEuLNWbXTRh0WSl7mSeiVS+JZIDtLZVigngEWcKZyvBYgpWWCa6gtx
         pCmA==
X-Forwarded-Encrypted: i=1; AL+hErGwcIFkCRXDIwHYLTT+XPjCGn7iNA7giWNchjYXgl/52h2+zZ/iShClhhDSSOB+j9Qc/AZQWEGvSg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+1ULaRu/+CHRcMJ91AhKTWw7SfhkHVVPNQl2ItLTUQJE4YDvTq
	5JtfiWlP7ldWbC8uiJRuQnkyUeZ2yFiJ6oJzNDCPAF3HVpE+c1y6pKD8
X-Gm-Gg: AZFdTZfj6+81Y70urSYvJw9nbaufXk4vy2AdDjD8H7N7D7YGgrp0p1wowz4x5QWgHMx
	uCOdMlplkXrCpX9QWQM1QuM3qCzLpcllgFBU9kZPKn8ZdMPDAK4/uvFz9M5R4NSivusCJbroH38
	oDFFrD4fifC4PyDmFLUivTa+7YdpS2ZgRILdYIkrq07p6PEK78Ned1xBuvEyeYrRADDta2VdZoR
	A+IkI2djkyJkXPnqqdl7+0dJF1YCTdIZFfFWnbKFEqHRxQXf52uCTAVFcwoa218kziGgs9PeDtv
	1LDXIII0mYcvSL4Mxm8VHLYamTax6a64mCIkh0HnyaP0G5H9B9fhl0MRpg2Wc9ypkuLk5iKFhni
	ReoqgeFN6ouX7h7N/i8TNQ1yu1JR9GpbS5qb2QLVLvVfTB5xmVGaxTudjG7C+ZX4tb0dv4a3xC5
	FsJaKPVjldeH2hI3JUhvm1LJmKXEupptsvX6zD3X60K5DB16WKTKZ6vow4nyod+8OU4PGkJTd6J
	VHZaqi5k7DrBLt6xAPfzYy4dnzLpI4CncZShOqygosnjKH7sGxZN0AUr05Z9Ck19TMORPkTLUVb
	4AfvGJEjq2C1mUIFYRNAL8OnIkb+bhb0hc+JxJU=
X-Received: by 2002:a17:903:2f87:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f03f1b6f35mr451485365ad.35.1796275221331;
        Wed, 02 Dec 2026 21:20:21 -0800 (PST)
Received: from localhost.localdomain ([64.118.140.61])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm218268065ad.2.2026.12.02.21.20.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 21:20:20 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Matteo Croce <technoboy85@gmail.com>
Cc: linux-fsdevel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Paul Eggert <eggert@cs.ucla.edu>,
	Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 RESEND] fs: shorten I/O that would extend past the maximum file offset
Date: Thu,  3 Dec 2026 13:20:09 +0800
Message-ID: <20261203052010.50286-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261121003356.290201-1-technoboy85@gmail.com>
References: <20261121003356.290201-1-technoboy85@gmail.com>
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

Hi Matteo,

I tested v2 RESEND on v7.4-rc5 (fe6ff8d5d), x86_64 under QEMU, on
tmpfs. It applies with offsets only. The test runs each call on the
unpatched and the patched kernel; "huge" is a sparse file of size
LLONG_MAX, "small" is 100 bytes, "mid" is 20 MiB, M is LLONG_MAX:

  call                                       rc5        patched
  pread(huge, 4096, M - 100)                 EINVAL     100
  read(huge, 4096) at M                      EINVAL     0
  preadv2(small, 200, M - 50)                EINVAL     0
  readv(small, 200) at M                     EINVAL     0
  pwrite(new file, 100, M - 10)              EINVAL     10
  pwrite(new file, 100, M)                   EINVAL     EINVAL
  writev(new file, 100) at M                 EINVAL     EINVAL
  splice(mid -> pipe, 0x7FFFFFFFFF000000,
         off_in 16 MiB)                      EINVAL     65536
  sendfile(/dev/null <- huge, 4096, M - 100) EINVAL     100
  aio IOCB_CMD_PREAD(huge, 4096, M - 100)    EINVAL     100
  io_uring READ(huge, 4096, M - 100)         EINVAL     100
  io_uring WRITE(new file, 100, M - 10)      EINVAL     10
  read(/proc/self/mem, 100) at U64_MAX - 9   EOVERFLOW  EIO

After the short pwrite the file size is LLONG_MAX. A write that starts
at LLONG_MAX still fails, and /proc/self/mem now gets EIO from
mem_rw() instead of EOVERFLOW, both as the commit message describes.

Tested-by: Ding Feng <dingf3ng@gmail.com>

Thanks,
Ding Feng
