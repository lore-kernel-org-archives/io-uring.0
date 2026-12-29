Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582381;
	b=DsTH7da+kGS/EUkVMX+6y35vOM6fLx1tf8JBrhV/4dEuyPHwJnjJDLqDn5orIeFEUgAY
	 9q7frh8kxLIYQaPiw5W/QhYfJueAFfLcgwyIFgoMdWPHXvs2KRnq06jvdLeog7uBghY1S
	 nl0Q9ZOQ8EV6T697kj55H/aWJBzOsbCOrwaquFA9MLWWnTc3alGMuNcAOR2MIKeQxVvXD
	 VrDGgqopsLIEts4aulkbur77516b2D7G4ehi56zwljhi8bigdpJfoEzDlkas6R2XADnH7
	 7VGNHQiGZYu8aqyoqxrhXwWCJSwd7+3N2CJq0JRFG7J2ugsY5rbnlYlUqG6c9SiVO4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=xj0ET1Mg750cvgzvbYIB68wtGS8qgDYHVEde8qdO588=;
	b=fAzpCiCnQFXa5TIyztwcJT0f/WAy89NxPeWqJwZ9AFjWMwXSIaqmOIMLCZxx0WbrQ2CG
	 ArA2fMxTrldIoXasZOUoC+LpxB5eEt4M2qVfbg+GKGTWfYjlC4OgH5FtYW+ueX38GdxEn
	 i0CSbBFWbVj7deiz2okq9JghcFNjMfsTl+l2Ckl+2GIe+NYeFKB/TTceLF3H8cR4Zdf5A
	 88jgzyPJnaHdStbypKHSeSyM+tKl2bdMWDLB1OGkAkhDat5/iCCSjJyC75eC1J3LVRBEd
	 xl1p/DPfFiJ/K8uK78IRW2Ad0YeUBiKNtkRKf+wEA/3QwRsapoSZTKGoXivrltg2D/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T9UlslUx;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDCF606A682
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 22:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDCF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T9UlslUx
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1d46385cc95so3937711c88.0
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 14:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798582380; x=1799187180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xj0ET1Mg750cvgzvbYIB68wtGS8qgDYHVEde8qdO588=;
        b=T9UlslUxQSzDJrOlI4mUTnQ2DJwrhSwjnncG7/hB/eGKDj83ZLt6ZX8gpUJcOrEfdt
         7V1CQmAcccmwkZmKqFzhwxZXqg9l6s5YqrtKser8cYz5n5WSCOwRDK06+EYOsknW3ner
         fjK2I5bNk3CWLWTi36zRAeWPK63014xcy7cqLcKzI2XkwtRdxUlw1ed2WtYgwXP5AWJ6
         BOxOEUm1eoS0F1C8GYKGv9DohGBUTLjYLl6bz9/NGSndsr73efBGWiYBZKySD+8hJgqz
         20dtBMe6stU2Pv12/I4NmkA8zRHg8xZj1OUC7Qq7G16cf/jPOSZc3zZVFsEwNjFWKb3M
         HvRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582380; x=1799187180;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xj0ET1Mg750cvgzvbYIB68wtGS8qgDYHVEde8qdO588=;
        b=yNq71YgERbGj177YkUhXWx8e2PLSMBkL5FVoDWRJZA18eLtg5zlTq4329pCcNW6UPA
         OeX8CWjb+ynZpWNsLpGzyYcxlMO3YyHS5CGl8lwFGLXIEa5R7QYJi0liH+jnkeN+zpnL
         IFrJQFPaw3YY0JGKWMcUhs2rr5xoOokh14XHXjKrzxdx+WaRWxYvnNfOn3+bnAIOuUC+
         1hQFjrJB602B8ECXL/PM6tm7sRrtPqNplsvF32Wc7RORZTqJ29AtaIb8Kvor04ubl/la
         u8RbglM67CpJH46V2M5ccHYGMf8zik1kK+PHx/71FfFsj5d1PuDnavffEOhXnu771CRw
         F43A==
X-Forwarded-Encrypted: i=1; AL+hErHntvKU0k0SOw4K9XFN+Zg+dUoZJZFs/Fj6avzDRX4hBL+a6vVP7So3CGWyLvbK8rc2JpeTq/0w4A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEksKNgcylnQB5j+K9zlT4dAVSvYA2UG4VSXXAj9X68KZv9PD8L
	Q79EKntLABkaaDy2G8UwXBIDf2PdWDWyyLtR7aNv5dD2T7Qzs8zn5HiIYPYKVlY5eug=
X-Gm-Gg: AZFdTZcwVdJ2U+rzq/pb5xb7mxNYoR359jOlABuhPm9r0Rzt3u0OWjAuh/JYE4J4/GW
	IIiZKKifRWmu2wykMliZdBqktUkz4JrgLVpdbkZ8trx7Kqu6gtu3B5l8Hqe0dVUSOSwZq9ZuRlL
	UN7YNCto75zi20iqnLFTGW+JbeSG1aJ6cK3D3dLuZw8rF8/AV8RxJdVKaJoisjE5FesyotLTebe
	5eZ7zVqDQd9MGzWA6qeBsAyoAG0UDLEO8mdqopQMjMrKsefLmP/iz23jN7st2wYKznrUn+eHgu8
	Tm5YJm533H18Kz2UX6J361f4nXv2fctpSzEtVYd9uZKom+jhRZkZO7tSzZ2UhltUccA0k0W8q8A
	nIizxP564+830ygGg/rxJbs+b2QR47wCo/5SKd+AteoBLaJfos5sxDxPqdKhDy/8Mp/06Dv44h7
	4FQFH8MfFPUpFcuLaXHtD14x/2wI2gXTe3/dX4OV0dgoqdWbWvhmpyCrhV6cKzdsJIYRn1VJ1QE
	MiR1r7h+u99NPOQq1qXcVOU4w7LIRY2JMA2N+luDuTsvEsBGIvlPFFNlWBwZ71sFQWI2O/urMgd
	bTGrcqNMyy4KaQ7jsUkCqLHNJxlQSQ33W8BYX2wR6ST/B1IN72rXfmaPCHh/ZJEfAM+SO+Lj5hh
	qaJvDVrqSOT+vR4eeA8ti1emaVYFvma+bp/Bo8fn3GCs5LNLPq8VUuKPGUM/Q50cqy1ZgCVhy
X-Received: by 2002:a05:7023:c9d7:20b0:1c2:7fa8:3186 with SMTP id a92af1059eb24-1c9b96cbd2bmr21378133c88.30.1798582379589;
        Tue, 29 Dec 2026 14:12:59 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm92088683c88.13.2026.12.29.14.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:12:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dominik Frisch <dominik.a.frisch@icloud.com>
Cc: Yun Wang <arsenova@a7snv.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261229184643.98541-1-dominik.a.frisch@icloud.com>
References: <20261229184643.98541-1-dominik.a.frisch@icloud.com>
Subject: Re: [PATCH v2] io_uring: start a linked timeout before the first
 attempt in io-wq
Message-Id: <179858237875.82020.1662997058493320895.b4-ty@b4>
Date: Tue, 29 Dec 2026 15:12:58 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Tue, 29 Dec 2026 19:46:41 +0100, Dominik Frisch wrote:
> A linked timeout never fires if the first attempt of its request is made by
> an io-wq worker and that attempt blocks or only arms poll. Neither the
> request nor the timeout completes. Three kinds of requests are affected:
> 
> - opcodes that always run in io-wq, such as a splice from an empty pipe,
>   and an IOSQE_ASYNC open of a FIFO
> - a request that follows another one in a link, if the worker that finished
>   the first one goes on with it, such as a read from an empty pipe after an
>   fsync
> - an IOSQE_ASYNC multishot accept or recv, for which io_wq_submit_work()
>   arms poll without calling io_issue_sqe()
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring: start a linked timeout before the first attempt in io-wq
      commit: 2604d657a316a4966d12a531133a0dcf69cf87be

Best regards,
-- 
Jens Axboe



