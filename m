Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713692;
	b=wnD5dvXN8HWba60ygBgG8Op91v87h1mG8+Kh01iuS6sYtaa8kJ+L6/6zSOF4hlZS4L2H
	 KbYeXtNwyDxPFFPoeOky4ypxRLXJ+Kvhv972M2oLfT/MWw8ReHjit7Ya1kYI5wexeS/cc
	 CjZtk1/G42Aeyn41BATbFo8Z7WiXGCGA2vla05wTXys6i/f1t6LYYpxtypXABEJpaIGB9
	 StYSP8DAjVlk2dziNzyZrzrOVCxnh8ekxzMqh0hg3FblRaCqJRF5MaWo1oQH2c+F4Oxz+
	 n8YLwy6LYdxzanaZTT86UIMwl5QVn3g5I7D8LETTVmn+M6Li9bZ+xK87CyM3LrjngUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2VhiRiIrsgyPJaL9h9w0yd6VRAq40tnEzLwRyphduCk=;
	b=yNeABVrwSF8qxkVdcvvzcElAfDou12kxSycRwZVfvvZzGNmuk9Uvvewx4Ea/FlWyNYbC
	 USRBp53zXj7ICpf7wIqTpj19MKY/d3npvX0wD8kU5wzbVC3plgwAut0M7tk7skRoliHsO
	 u2ZnvPfDi7ga7bd7MxXVSGEAhGeRBbCYsrd3rhikcnklfIoKia0WWGGzePep4nWncxynY
	 TtoeUljIy8eZGcTbwB30FfuG9/HkeZVGISkrUrMoLkTPm+d7gAVE5L6e8EiNXJ7jPjmJ4
	 +EZoq/wiEw4+0d4/oLW13jY5O2I1cs0dY10dN8Y3MiWkkpjdxjqBrL2J5mQrr/LR0qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RE9Kl/zq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E12E606A334
	for <io-uring@vger.kernel.org>; Tue,  8 Dec 2026 07:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E12E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RE9Kl/zq
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so41238935e9.3
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 23:08:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796713690; cv=none;
        d=google.com; s=arc-20260327;
        b=hHJTICa0mV87YDE3GB4uvEs7IqGjNvqo74WZp0tURzlZwGPciYiChNIjArpkDhI+kz
         /+CPDW629bSujENt2a2CbujSPAhIfCgQT8YXYSlwAynFXCSvMZQiDgHA82rJiTJB09g/
         V6gpzWvijukDddNr0QEq0dxonUYCRg7ciSGkkHESGXSkem8nQer1kO0irt9UYxyxSmHq
         5hOK4FCN4kJJNrx5QDVLYerjaCycTihPKwTBj/u6pGdWDnbncfI3E/OiN1A25ZOxd3+e
         5tFs5hq3fHnDSe6nJnq3GXR96eBnAZeYj5ik7xHnPFE4Xynh/JOIlGeeTeKiSt2dgraP
         TGvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2VhiRiIrsgyPJaL9h9w0yd6VRAq40tnEzLwRyphduCk=;
        fh=9AnbIvXDlH48keM3zOBVeK3ZH4GXOiVqRbLLAs73As4=;
        b=qTDWlkn3eVr4IL31DsD/ZpO5npYOLgj9vs2NB4X1bho5+Gxpd5+yMHTa1MVYB1wcVx
         c8sLf0Jtu+qRSUNzPgJBW+YJKkw7n+v9AStJf62GgFtcakUvEEzBX8jQEg9eWIphMW2+
         r3TmbUYsd4PczqVZB4nvYY7vGElVks3EH0j5k7YH4Futs7qWMFoMrCJwrXNa+LQTD39x
         DSyhIyCLCUBl2DgTeHUdZi+RCOXaHb4k7Wu439kFYqB7rfG+8en8zmP5L7tlLMhOsfE9
         HKORjOO9ZtROJZjyZs7821XgXXXZ2C0xJxvAvHzYtrPtUxdDiWEFi5DCzLvE2AMM9ZAZ
         2yog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713690; x=1797318490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2VhiRiIrsgyPJaL9h9w0yd6VRAq40tnEzLwRyphduCk=;
        b=RE9Kl/zq+ifbYkvi0qs3z7aIYaSTju+qL28bsTEnxTKBJFPv/vQ82rumhoZXEddVIm
         Cw1YcSauZJrhyaXecS53faKNiwQh2aCDNvk0SOnWdhqmGdiLeudcL/TZw8Xg+5200koz
         CqsNk3CK18g+xh8TAkG/WG6mil/4/58GJTbYwMQw8gjFOeiS+V8PG2zl0KjdPH69gXRY
         3EIGHKLmex5+3ZxsBNfTT0FhmKSYBTaXUgtzVXNtTJq6jDBZWrTaVZgO2meGSwn9VVC+
         round+07QnyYTnnRHS08BUcJ75ex0HTxN4NioJufpQOwitVeyJC372VvZBaRsOZKORFB
         ikPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713690; x=1797318490;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2VhiRiIrsgyPJaL9h9w0yd6VRAq40tnEzLwRyphduCk=;
        b=Z+eiwVzKuz/Ho9qgH9B7CsqlVj6j1BFJUvVjxZ+CpL94vG1y7MJHuG3PPKaDAsGYNi
         INzy4zfoyBy2DhLdAtEXnCLHgLAB0+kJQnFvc/L9Vdo3p95C8XVC3B4XKFcATCK09ZkL
         6C4U555pC+QE5y+07DvWUrdNKvkP9qSlhyvN5sDvvmt3cunp6HIbo6u5cQia7UU4O/qt
         mj66H20xG3yfIAfHxY8TyRXQcSwJknRodoRdu50oo5SIhWJTK2tLhfHilj8puTCZ5naT
         3WTEqcnh7glXrOd3JFeX55UMmZa4hHcLW6TpKwbgpY3rP//lg7xJb8n5D7PrCjUEqCsD
         Pa5A==
X-Gm-Message-State: APuU4Z/FiLDNOcL2Y3Ld8LHVDvbL/u9habq954wei9rmd78NSmQUocui
	yEiTuKQjbhQRsWsumnBF0PxnS5S/VgnBjD/sh9mK8yEFpBXdCeEirZuMQku2+5hslu60i82galC
	SrgKyX3q+VfwxkVvRB/MWxVNSG0tagoRrVhS8
X-Gm-Gg: AZFdTZdk8qRp5wiY3hkeXOMhL0BqrzKusBibolilLkfx7qMatUE+woBuEa8ddDMd73E
	qB0DietK2Yr7/j+hL7VbigyrJNatiJ32W8JIDt0OdlrZQmhuQa4FoTfTTjeXFIsIMDs8ZSkHKx8
	hwfrmwUIj2ni0gMI1IjoxZHIWQ0wEX9hYKDlC6LeAqckxdA0VI75Y1I61ARmQcU7Yj4K5mdWbFy
	iLUgxw5hiOL+vkcNCIHGfSKkz4G/o7wKdUUSUhP2adjpUNuBIOMXq8w6uuXFV8+1W9xFvH1M0na
	QmXEU5qKgoEf38+IDIwZGW+F4KvInS0MUNgYJA7ResfmgeY7GacrPMiGIcjipm5T8T0D+kUtibU
	+uPYyxcH90yAHeDGSV6J+IUOT9t57XXcIjQ==
X-Received: by 2002:a05:600c:3544:b0:4a2:1050:aff with SMTP id
 5b1f17b1804b1-4bbeb8bf40bmr259390545e9.6.1796713689879; Mon, 07 Dec 2026
 23:08:09 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com> <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
 <b15a186d-93fc-4eb5-81a0-63b6ad3b35ad@kernel.dk>
In-Reply-To: <b15a186d-93fc-4eb5-81a0-63b6ad3b35ad@kernel.dk>
From: Henrik Johansson <dahankzter@gmail.com>
Date: Tue, 8 Dec 2026 08:07:57 +0100
X-Gm-Features: Aa3M54rNSD9kddC3-dMjFSy9BXaeLvHiIeiVF9qprgGxqw9LceASTSaWUBPntbc
Message-ID: <CAKOF694nj6Gi4kkpQC4oj4c9nJVyaSX7N-g9L7ORwvuR4Xr9cQ@mail.gmail.com>
Subject: Re: [PATCH RFC v2] io_uring: add support for copy_file_range
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:09=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/7/26 1:56 PM, Henrik Ma Johansson via B4 Relay wrote:
> > +int io_copy_file_range(struct io_kiocb *req, unsigned int issue_flags)
> > +{
> > +     struct io_splice *sp =3D io_kiocb_to_cmd(req, struct io_splice);
> > +     struct file *out =3D sp->file_out;
> > +     loff_t pos_in, pos_out;
> > +     struct file *in;
> > +     ssize_t ret;
> > +
> > +     WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
> > +
> > +     in =3D io_splice_get_file(req, issue_flags);
> > +     if (!in) {
> > +             ret =3D -EBADF;
> > +             goto done;
> > +     }
> > +
> > +     pos_in =3D (sp->off_in =3D=3D -1) ? in->f_pos : sp->off_in;
> > +     pos_out =3D (sp->off_out =3D=3D -1) ? out->f_pos : sp->off_out;
> > +
> > +     ret =3D vfs_copy_file_range(in, pos_in, out, pos_out, sp->len, 0)=
;
> > +
> > +     if (ret > 0) {
> > +             if (sp->off_in =3D=3D -1)
> > +                     in->f_pos =3D pos_in + ret;
> > +             if (sp->off_out =3D=3D -1)
> > +                     out->f_pos =3D pos_out + ret;
> > +     }
>
> Let's please _not_ touch f_pos at all, it doesn't make any sense for an
> async API. Both conceptually, but also because it can race with other
> users/writers of it.
>
> And then the usual complaint on requiring io-wq to perform this, but
> probably not a huge issue for something like this where you'd presumably
> do larger copies.
>
> --
> Jens Axboe
Makes sense, I'll drop the f_pos handling completely and reject negative
offsets with -EINVAL in prep.

Before I send a v3 (dropping RFC?), I wanted to ask you about the two
small questions from the cover letter:
    - failing IOSQE_IO_LINK on short copies (like splice/rw) vs errors only
    - keeping audit_skip =3D 1

The current implementation on those two seems correct to me at least.

Thanks,
Henrik
