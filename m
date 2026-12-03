Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313189;
	b=WBzU8XGDlPFkJbiDDzVFf7gg2vSgx9COd/8szFNIdWcDoPup76NwpZGXxYKUfRiHqF2G
	 81XzhUN6UqIn9wmldPTdCd9f4AiaXejO0X23ukWFV8PWqHYhLA609NYgGXcTOEWROLRWy
	 8NBpRElSBYLRCiFjZjqWkgPD6iZELNNx2JN7wMHjXqhqudOtTSSE03b85P4oKmxy4BjTN
	 Bie310utBLMkIRPn6+Pztz91u9oPsPUxxc8E7+BsN/qmC774liRy0q0XMzB5ey9d+16ab
	 /aGm1ki0bcqQYPbT8Yimmx1aT8xkXevvekKih5SV84NQuPgzdAGCE01vAU0gmea0MAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313189;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9527FqKsxvZSJS8YtQo2g8P5aA8bx+i6LCB+trrySn0=;
	b=Lk/Jnx1KlEvMHmp4QXYdU+Ft8ABFKt95JUpZx4PhtCTON39ZkGf+MqRSUFb4IDoj3X2X
	 QoXDA/G662CzRShVG+xo9/IxL8GQf4KRFYG0PpFsvVjmxkbc2/2FM55SB0RcVkrqMJEbt
	 EK333YOYoEt7XoX1ZX7PrI+cFAyv6AdAHEv9Rf47/mcPHvseHzHKc2UkKL06aZdEjscTw
	 V7IHbTpxML5BlZRX4TZetaIzGdHo7H1yDusvDI4INouYr3zahbA7R6JHV7Eoe0MMMXcA+
	 VILiMZnogSd4yF3pDKYdlKTIYZKn60YPt2EoIioWcfvT9adRO99IBDaPHgv9zg7EGBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=n+O3zT0D;
	arc=none smtp.remote-ip=79.135.106.116
Received: from mail-106116.protonmail.ch (mail-106116.protonmail.ch [79.135.106.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A8C8606A322;
	Thu,  3 Dec 2026 15:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A8C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=n+O3zT0D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1796313185; x=1796572385;
	bh=9527FqKsxvZSJS8YtQo2g8P5aA8bx+i6LCB+trrySn0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=n+O3zT0DmHTINchOh/fV/YyEDxfVfro5DtFxN4hty14WTkCBL78kIHx66LpkgjZ3z
	 wR6B0zJSSsSR0DFMqM1TBYfX1/SNnZirCmgqqXxNl0d+SrpMvkbemAH6j2Y8CGyxOo
	 P3qnTyD2ZzplE1A55Wv0tk3Dei0lzr6+UXEa1AUBaekqfQLotnYAib896HJhe69l6q
	 hCoOEAtbQJiZ40R0g7BAo6fFwkxbxaYBNgG5GbDEASN3AYOt1cBvrTt1oPMkAEMFFc
	 a0Q9Tf1EB3e0fLCzoygRfRnK9u7xnVGAaVxSsCR28M2HGca8FdcW3vRXBHVAoQWFOq
	 AMJsZxCEy/+EA==
Date: Thu, 03 Dec 2026 15:52:56 +0000
To: Anuj gupta <anuj1072538@gmail.com>
From: arsenova@a7snv.com
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, Hao Xu <haoxu@linux.alibaba.com>, Mengmeng Zhao <mengmeng.zhao@linux.dev>, io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] io_uring/rw: don't reissue requests that were issued blocking
Message-ID: <pvesDLR5SMHQpMlLI1e9m0YsLENxIWNPeqla1JU1KZ_b2n47celRjJIKp_szlyzHyib3DBsYGHhzrFKzgSbkYNfMi2ldvPeWBYnmI66-IsI=@a7snv.com>
In-Reply-To: <CACzX3Au1hMCXig+yapY1mKo7chxt9SK1fw5KHsCODGC36ONKfw@mail.gmail.com>
References: <20261129183214.3303492-1-arsenova@a7snv.com> <20261129183214.3303492-2-arsenova@a7snv.com> <CACzX3Au1hMCXig+yapY1mKo7chxt9SK1fw5KHsCODGC36ONKfw@mail.gmail.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 0584f32a11e4262aeaa64ade7f489502725bf5a3
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thursday, December 3rd, 2026 at 8:51 PM, Anuj gupta <anuj1072538@gmail.c=
om> wrote:

> > diff --git a/io_uring/rw.c b/io_uring/rw.c
> > index 3a8559ff4dc6..7917d1536c47 100644
> > --- a/io_uring/rw.c
> > +++ b/io_uring/rw.c
> > @@ -490,8 +490,10 @@ static bool io_rw_should_reissue(struct io_kiocb *=
req)
> >
> >         if (!S_ISBLK(mode) && !S_ISREG(mode))
> >                 return false;
> > -       if ((req->flags & REQ_F_NOWAIT) || (io_wq_current_is_worker() &=
&
> > -           !(req->flags & REQ_F_IOPOLL)))
> > +       if ((req->flags & REQ_F_NOWAIT) ||
> > +           (!(req->flags & REQ_F_IOPOLL) &&
> > +            (io_wq_current_is_worker() ||
> > +             !(rw->kiocb.ki_flags & IOCB_NOWAIT))))
> >                 return false;
>=20
> With IOCB_NOWAIT indicating whether the attempt was issued in
> nonblocking mode, do we still need the io_wq_current_is_worker() check?
>=20
> With it, a nonblocking attempt completed with -EAGAIN in an io-wq
> worker is still not reissued.
>=20

Good point, my initial change was overly conservative.

With patch 2 applied, this check is indeed no longer needed. A blocking
attempt from io-wq never sets IOCB_NOWAIT; io-wq only passes
IO_URING_F_NONBLOCK for REQ_F_FORCE_ASYNC requests on pollable files
(such as FUSE), which patch 2 already prevents from looping on reissue.

I tested dropping it on top of the series (the FUSE reproducer with and
without IOSQE_ASYNC, NVMe fault injection, and the dma-buf raw bdev
probes), and the results match v1. So in v2, I'll drop the
io_wq_current_is_worker() check here:

=09if ((req->flags & REQ_F_NOWAIT) ||
=09    (!(req->flags & REQ_F_IOPOLL) &&
=09     !(rw->kiocb.ki_flags & IOCB_NOWAIT)))
=09=09return false;

I'll wait a few days for any other comments before sending v2.

Best regards,
Yun
