Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796302311;
	b=E80av95VXJnu1TFfxUw8zhVC6xVe9YD+WHkAryIQMlGlb0Oj1ha7ozBVb89tHEGSw4va
	 rJmf7FDnsC+d8MN14o4whSlGJOjjBX5EvIMqxsvJx8IbmwfFpV632x4I1ga3xUR0icQYW
	 MuQVkIXSPa5mpXqFGbKIP2IzO8+5yfEPHpraSHcmOXysk+9Z5tmRqN6bguzACILiw31Rj
	 vrZ94/LlEer+HIPvTke9HLWD8yJfI6rOyMw1Gx6YWpdT0MtOgANLadmxSnXtiI11qzyX/
	 RAuF9g3JPySWgQ6+d6cXgXu7Gpl5EECkjZ/dYfc/1EXhdYTKMql0d5uDca09RKMSsug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8tnry65BGv0QKfHGrnjV0aqu+UgqxTV7U/+cskwYfv0=;
	b=bZh/q+ufMM2i627q4sgQe2ErLx1A03tngaC07jE9DGO9o5wD3aB8Bm7eEO/ZWT1ZuhUP
	 06ggxX2+lUaO6zzZA/wxpwTE8Myh5WFKXVyqHuuYlNyWPLIt1BCivRtQcVBNQJPaVYuLS
	 GddvCO5+yys3x67qQGn/bKgFoeTMGAYVAsfBH5NGQ8sxwHDUiQlCH3y381SUM9V9z8RmT
	 ONRNcNXl9ywHJfXD2XnAt2xH6SZa+zTg+DZ+7EPYJ8P/sTsTYBJmGZGOsrGJ+dOFixsYz
	 yXTOxGsud5LbALXj9E1ft8eljV/f7Xg+Nb6YII0DHUX0Ihj1Tls4Hh0z6JOzIewwHPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RswbLN/q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D3E606A330
	for <io-uring@vger.kernel.org>; Thu,  3 Dec 2026 12:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D3E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RswbLN/q
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so16675831a12.1
        for <io-uring@vger.kernel.org>; Thu, 03 Dec 2026 04:51:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796302310; cv=none;
        d=google.com; s=arc-20260327;
        b=f2IvYGRUPwqYl6jEjyWV6HgNvmsBXFzlVgblk9m4vda+b9UUioeR3iK43ev8NaCKOk
         G3fnznYPkrto/khY7TieJbpdzVtVoOvfUDk3BC6+ouVZC22grSz+Wbw4prcmspYB3ktf
         TvvwDe+nipcZOC+FD2N4WwBm1WVMKiM0mkEQPgNv/vpEJJstZ+Z6K4O3fm4N0tHqIynZ
         t+N+0ewg/pHmdhzeTVGhVSooDSm428IrL8sinZ8ZYVD3Yc128Yzfo5uk2qw7ienH3Zr4
         YX2sawwlVsyxIy3GBYycSm6wibfb6ILEdkawF8XWdXI0J3nvXBNHfF6dyqvUyWXBVEIy
         L/+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8tnry65BGv0QKfHGrnjV0aqu+UgqxTV7U/+cskwYfv0=;
        fh=Ud47+jMNSKQao70KtXLUqlT7Vda2Hvb9XnsyPGYAM0U=;
        b=Tgb6JFYPhmKMXjldtgU12d0a3f8O3s2lNSsMj97/i/B7DzLdGFUZprhl3maPU44XQs
         fGrYvHJQduChhtMgp93uYmKibzkAsoLzRa83YNCnMob18eFooOdN225tbeif6dPDCVrf
         IwXHunlWtnjWQfJfExYmivVCptu2xCbj0PkOiGNv5VblEqx0lVA387viQtb9lm07fUKk
         Lcgbzth9WhQn10D18R17pZvozjLvlKdWpxareqsNCfI0LCla1wyOHgG+a9THgFdi13xs
         eH17W/G4pgcPMPIbvH/clcPKW43dGU7aeoZpROaNN1hllFvIlvEjpKaBr9farUuacpuy
         VnxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302310; x=1796907110; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8tnry65BGv0QKfHGrnjV0aqu+UgqxTV7U/+cskwYfv0=;
        b=RswbLN/q2iYXfjYmLJwzRqt8uQ/WCXbcfdYYEuBFFfsur1cjhRYp0eR1YEFkPAFsBV
         t+kTrj+u+/oyC3G7XcUBb2chsEkP5kRDJLHgofdymJzvBy56cyl4Eebab94VpFPpKQVX
         fNUo9iD8CqzBu7GgON4sUKLhH7/IWxSBxBP0h8T9kfjwRLlXvU254zKsDfMAVqw12Hkn
         sVcQ/9HlGTEV8sYk70FA87ORj1bJxmKN4PYSAuMisSihTvlVSxU4ryY6NtCnNlt/yDXu
         7LDzDVvLkqyQIn0tHV5CLHUuE01Nrp4ib7M6Wnx2xYixTVXHj18wjt3J3S07nBgG066U
         0ZMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302310; x=1796907110;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8tnry65BGv0QKfHGrnjV0aqu+UgqxTV7U/+cskwYfv0=;
        b=qi3njYJJUkpIro9enmKSgzPPakPMI2UdxUsAomwm6QgnNpxs9X6YX16sTLB0W4Ru+/
         4d4d5dDaFQIgd/77/pJ/LJ4rJM9IEKp/4XogGh7Wf6JxVQxvLBfemqZQX8s9tho03xGz
         t2bJ22LewqhyKwMhIAWGh9fTz/UTw6Bnb9uiJ04R5vHsrKf2XIH0b8vwhq9HEJAWyFzD
         aR7Js+zHuJxyaYi5t+peLRhALj8wvGuhacu1Hz5jbEj6jkPDyeeACeQrkP4k1Qtp+TG8
         QtYW2ObEt0bzmczon2eC1YDoSHxRkUryBtf/5MzZvLe6+Giy5oWz0OFjOV2LHWE+DXCk
         DQiA==
X-Forwarded-Encrypted: i=1; AL+hErE1iTqZwyp/6H1x/e5vuREMT5+4taedKFhYsjm0VGPAMtGUP4nLODhbovo23i6MhFe8FOWu5fMxcQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8PNKIBB/283tNZrNyzqlQDT75kZN18meR6M6pqRnpq8btjbWWx
	cGMci2GVBruHEwqL6Vg6b91IcUnh+xQ9HMzL9sbV5z5+YE4XKX4/RvmCAA3+rPqQJ/IbVTrG+Yq
	QO288fZTw5vcpkDN8Cs2idNLs22A7Kg==
X-Gm-Gg: AZFdTZdQW1EuRuDXFiGsb4s1JEVXz9AE9w36NokJFzAUuyRpjrTjcm99rvTPaSKPK+A
	Ly/QnFlvc1Cdz+bRMMO/YAtsZyhY5wcRO38WAdbq+rkbMHBMSAELGtRpWhbCQ90ffYCa+K5UE5W
	TQENucGfimiYEIfSf8YyyXPH323dqrwOUPw8dETCq8qt+GgVh6YhrqbTW15NTQBrE2gdqR8j/Ps
	4S2ty9FinrCgEDv2U5oPsHIJ4dUZlUInbPJOJ4fG2jyMZiyG7rtYfM/4iUGu3sAPtXAThxCNQZz
	bb0YlF/xetAy+2gK5L2drDxfX0L0JC6/jRaH5eXU7hBYdO3WAdY/ycKsOt8b2U3thsCjqPgIhiU
	PxS4FwPcvaNLBCo44RcVxrPvUsyfX9uxSGUwU1FiCF73wOfg1QQ+H3nCCTKsgfGP8FoOFzZQAhv
	7DnQcA123Y6daSR2BrV4MLBv0ZCC9DEvSCJafffVdLyzpVvw==
X-Received: by 2002:a05:6402:2744:b0:6bc:703f:63d3 with SMTP id
 4fb4d7f45d1cf-6bc703f6a25mr3279913a12.0.1796302309539; Thu, 03 Dec 2026
 04:51:49 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129183214.3303492-1-arsenova@a7snv.com> <20261129183214.3303492-2-arsenova@a7snv.com>
In-Reply-To: <20261129183214.3303492-2-arsenova@a7snv.com>
From: Anuj gupta <anuj1072538@gmail.com>
Date: Thu, 3 Dec 2026 18:21:10 +0530
X-Gm-Features: Aa3M54qme8c3zeFXZcl3vH4_Jj84SKU3gPkaObHNuZ-nOqCrTQAB552rPH7eJMk
Message-ID: <CACzX3Au1hMCXig+yapY1mKo7chxt9SK1fw5KHsCODGC36ONKfw@mail.gmail.com>
Subject: Re: [PATCH 1/3] io_uring/rw: don't reissue requests that were issued blocking
To: Yun Wang <arsenova@a7snv.com>
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
	Hao Xu <haoxu@linux.alibaba.com>, Mengmeng Zhao <mengmeng.zhao@linux.dev>, 
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> diff --git a/io_uring/rw.c b/io_uring/rw.c
> index 3a8559ff4dc6..7917d1536c47 100644
> --- a/io_uring/rw.c
> +++ b/io_uring/rw.c
> @@ -490,8 +490,10 @@ static bool io_rw_should_reissue(struct io_kiocb *req)
>
>         if (!S_ISBLK(mode) && !S_ISREG(mode))
>                 return false;
> -       if ((req->flags & REQ_F_NOWAIT) || (io_wq_current_is_worker() &&
> -           !(req->flags & REQ_F_IOPOLL)))
> +       if ((req->flags & REQ_F_NOWAIT) ||
> +           (!(req->flags & REQ_F_IOPOLL) &&
> +            (io_wq_current_is_worker() ||
> +             !(rw->kiocb.ki_flags & IOCB_NOWAIT))))
>                 return false;

With IOCB_NOWAIT indicating whether the attempt was issued in
nonblocking mode, do we still need the io_wq_current_is_worker() check?

With it, a nonblocking attempt completed with -EAGAIN in an io-wq
worker is still not reissued.
