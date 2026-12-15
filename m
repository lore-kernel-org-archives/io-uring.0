Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354488;
	b=u7B1AUqJVv6jB124huDKMl+uEwpoaPlWypE0VibRZ3KNh/eWLh3Uq8CYXe4uPc5KqyB3
	 dqNhkkv2OPGvu9e1tBhYEk2LJrwFBhjGdUYIOXFRREef0g/Q8m1WFwZyAEF7wQ6sooiJq
	 +u+vAVNDm7drPfpNZataA5gwvD1j5/j7h8L8bPFjS+LWvFWMomBdcgM/kevyQIkdSTA6V
	 J6aXLYnAKRnpJVTGyI9yLYcq5fmQiHecCN4QiYmbmV1jy0AHtsCzL3Fhyii7lnSddip+R
	 XUkztFla5xieCo/phst5ykajjlRKC4wFLLL/2Hu/rG+dfYANfX+hoXmpd7bJL6qA06w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=HKYsCeZeVfV4BUrxLL1+YljhNrA00sCzs+vygXOqbjA=;
	b=b+nCpL8ySqyPw/M+ISOv/+i16uQrpj5KjP33a3kQbDnaAGKlTmva7bIz1YmIi6sLo8wB
	 3HYk6IF2f+CFbKpAMO/J8X6h+sXxrhTs7C+GlTGynyGAJdcvNBXvyY4LOsCA88f7Epbva
	 Jzn1NJeTPbVwddvUNRN8+d2ATSjd14HOcgdkrnJayAeARI8eVxtQAiy7m6tshb36Zcc3f
	 2ERP59oyOohWJ9EQAW70ZzXtrv09p1PubH5Okmqk34F3AqM2TyfgHKmDfisCBgP7umGpT
	 /DUCzwhtiGoEsmq1QhB7QTDANIran7b2pOFonrhW2rJaXg+rPlmNXRth8wWihY0Prxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=dFOvDioW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B792606A324
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 17:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B792606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=dFOvDioW
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6ddea4b8ec9so28756eaf.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 09:08:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797354486; cv=none;
        d=google.com; s=arc-20260327;
        b=Qq5feys6VTkT6VK65oe4YJ0xPnx+xUKyApAzetqn6R7uIZoixhG8kjc06kNENffvV3
         fRXjiKIh0MdOSqGrwGmwwWOUX2Z2e6fLrERvl72wbiR626e1ECep3XTdT5S+CF2QDAUa
         WfrPUG80DDZyDggjDA1h5i2irmWDSE+7Er7PkyaY8yB/JUyIMuSr6sdNHU2CjWi8YzH9
         lDb+qRZpuXd2nBcBasOcIP3nanGiMk8kYRi3+zEttLSWzMpFcp5uW8uR3LpSBuHPP3Jr
         hS4Mj1KD/3agOnxQ4v4LJ8jzjYC1YuECHbovm8FP9G73uOk45YcnI4E2L19xzgiiBEen
         mC2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HKYsCeZeVfV4BUrxLL1+YljhNrA00sCzs+vygXOqbjA=;
        fh=uVf5YuuU/F+B1YHA8skKqx1mQhSL53yKZ8/hH98wKNM=;
        b=SlMSFxFMPgRe+9+NbKr8Eutbvd0AiRS+qSfdEdGfAE/fWSUWloEqbs4gse/HMR1uNp
         EY1w7VlcN2eBuQGtwsVzruQI+fJzLEfdtW00iNPtKOP+ek+ErYXFvqKkvzOnlPT4Q7Zc
         am9ZBcnu9mHEtiNFLeJTeei8VSTwHlX2M+TXi8qxcAWapmGKP9pCbAu38cXSEg2qFV+J
         31qcmvhVGVGfbf4ShYHbU4wtEkZ5QBAYnUHod8Ew4LUbGgQ5duEXk06L4oiHDwMAJl6h
         ah4+upqxZkHarkcv1Jl0eGuPYzYXW77LwwHHXuHZ95OgJGBZvIZ5w6qu2LDztEb1+Rfb
         cVQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797354486; x=1797959286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HKYsCeZeVfV4BUrxLL1+YljhNrA00sCzs+vygXOqbjA=;
        b=dFOvDioWrfc0Lbn2dktoSGD8DXva8FlaDFS+bPp0/4tk+q0kOShUCyFBfVoG6NC6O9
         izpBsLzeQzk+i5lVW0vWgkqOuN9eY92MWBWQfrX3zNUzEGwYPHm/3rO10tAktdbWHD8f
         kplxmyK7fs5zdIQhnqcpCuY45q1hr+dd3PU3VD9IOiQGrZoW+hls43u41Nt9oF89JLL3
         YsnHHrcGmmOVT6U7v+ZYR0lT2dqgX1stf6fU6zl6W1shdyUCf3r87n/r82JpEmxIK6mB
         cCHcAubby4+GMZxZKbZx7QrsG4ZHlZgqRCZZ0dfK7rKZt3BKDm1qcnuJZbgxpFPbhxII
         wX1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354486; x=1797959286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HKYsCeZeVfV4BUrxLL1+YljhNrA00sCzs+vygXOqbjA=;
        b=SCErm1ZqIW5a+hhpDS7L59Fc1KRulLHqBWFWRx5gg022PNgEJqd7GI8Hp76AzLZemr
         TSBaHekwjc8YIiE+3DXUfxWaWiCxB/jRlNxK/LaJL0UYJAsw0UAYyK37eMMy8NU3zEQ9
         ql/LpVUjqS7Uj3OGVqxRgw03UKWXVhgti+a71byEh8BNoSyD2jyzzoJZ+pIjCogqMB9O
         0LycKlv5Lq8pU7Zwkryj8QNhhFznILGjkzujHqpfoc2apQ2qpZMtV10uwfhcZ6W2EZKI
         WfkWe9b4IL8bCvDJAmfZynR41INPXiKPz3F/ClQkVr2eZknGftGj4L1FpJFwjlmjuaKb
         /R5w==
X-Gm-Message-State: AB4q+uEFY2hZAi9K/UNl29+enzc66ERPE4tEmuEgq9KV/x7FxbHEJlO6
	9B3RozpctXD468JXl+tSYvL+un3UjC2VqHritj1CK8gLX/h3V/It+SUGwBoWf4Nq7xoEMKA8p/f
	kp3ClFn/JqtTWHsktAukE+1SQImEs7m0654XgiWpKLtNMuA4aYifrH9A=
X-Gm-Gg: AZFdTZfLozJyb1agOihg/zm+w97aqExQkTCF2wTPyQ5T6SFYxXwmRlV4fqCYqxfdKpU
	ORJktGynXcjpkCpxsgrtC7rhCTYCk5rYpuPg46ZqdAGNjmmMnIeNMJiFNJ2LdeirGVloSLSFD9E
	CJuhtsLRJzwbVzb6DkyjDWvdtEtlkBMuBoECgxuR65U/OyxOaW1YX4mjps0xMexQN6R4iuP75EU
	9rb4V5vFxLeBx9tmlvUT7P6vqqJvjUSXmyq5HyA5n0E3tZC1Cymgm0Firy3k/gp/ppD+rlV+LYF
	B6eMRMEUc44AAXCZAHjxaSxQjxLrNhT7XvFnmRtyN4kq3JQFagtJ1o8AFbzKtSRrITlPBKqVey8
	g5Ds457trBUN3UNtzwVod7h6ggToQZrZWsTmDzKrzhyyE/TB49pf1N4fRRYY=
X-Received: by 2002:a05:6820:c2cd:20b0:71a:ed80:f0 with SMTP id
 006d021491bc7-71dfa12f405mr2352542eaf.2.1797354486250; Tue, 15 Dec 2026
 09:08:06 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215032705.1249856-1-axboe@kernel.dk> <20261215032705.1249856-3-axboe@kernel.dk>
In-Reply-To: <20261215032705.1249856-3-axboe@kernel.dk>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 15 Dec 2026 09:07:54 -0800
X-Gm-Features: Aa3M54oCr7IvkDe6zuv2N5BoH0OADaZtgT0pENQAGh4pGyakw2_taJVt-11xcZE
Message-ID: <CADUfDZqEd4S6YDyqFdqJz4HLoBO5p562PD_zpkmF415gUx6mfg@mail.gmail.com>
Subject: Re: [PATCH 2/3] io_uring/waitid: pass destination pointer to io_waitid_copy_si()
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:27=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wrote:
>
> Pass the destination user siginfo pointer explicitly to
> io_waitid_copy_si() and io_waitid_compat_copy_si() instead of reading
> iw->infop directly. This prepares for multishot waitid, which writes
> siginfo_t into a provided buffer rather than a single sqe->addr2
> pointer.

Missing Signed-off-by?

Best,
Caleb

> ---
>  io_uring/waitid.c | 31 ++++++++++++++++---------------
>  1 file changed, 16 insertions(+), 15 deletions(-)
>
> diff --git a/io_uring/waitid.c b/io_uring/waitid.c
> index 562825282f1e..883384e64df3 100644
> --- a/io_uring/waitid.c
> +++ b/io_uring/waitid.c
> @@ -222,13 +222,12 @@ static void io_waitid_arm(struct io_kiocb *req)
>         spin_unlock_irq(&iw->head->lock);
>  }
>
> -static bool io_waitid_compat_copy_si(struct io_waitid *iw, int signo)
> +static bool io_waitid_compat_copy_si(struct io_waitid *iw, void __user *=
uinfo,
> +                                    int signo)
>  {
> -       struct compat_siginfo __user *infop;
> +       struct compat_siginfo __user *infop =3D uinfo;
>         bool ret;
>
> -       infop =3D (struct compat_siginfo __user *) iw->infop;
> -
>         if (!user_write_access_begin(infop, sizeof(*infop)))
>                 return false;
>
> @@ -247,26 +246,27 @@ Efault:
>         goto done;
>  }
>
> -static bool io_waitid_copy_si(struct io_kiocb *req, int signo)
> +static bool io_waitid_copy_si(struct io_kiocb *req,
> +                             struct siginfo __user *infop, int signo)
>  {
>         struct io_waitid *iw =3D io_kiocb_to_cmd(req, struct io_waitid);
>         bool ret;
>
> -       if (!iw->infop)
> +       if (!infop)
>                 return true;
>
>         if (io_is_compat(req->ctx))
> -               return io_waitid_compat_copy_si(iw, signo);
> +               return io_waitid_compat_copy_si(iw, infop, signo);
>
> -       if (!user_write_access_begin(iw->infop, sizeof(*iw->infop)))
> +       if (!user_write_access_begin(infop, sizeof(*infop)))
>                 return false;
>
> -       unsafe_put_user(signo, &iw->infop->si_signo, Efault);
> -       unsafe_put_user(0, &iw->infop->si_errno, Efault);
> -       unsafe_put_user(iw->info.cause, &iw->infop->si_code, Efault);
> -       unsafe_put_user(iw->info.pid, &iw->infop->si_pid, Efault);
> -       unsafe_put_user(iw->info.uid, &iw->infop->si_uid, Efault);
> -       unsafe_put_user(iw->info.status, &iw->infop->si_status, Efault);
> +       unsafe_put_user(signo, &infop->si_signo, Efault);
> +       unsafe_put_user(0, &infop->si_errno, Efault);
> +       unsafe_put_user(iw->info.cause, &infop->si_code, Efault);
> +       unsafe_put_user(iw->info.pid, &infop->si_pid, Efault);
> +       unsafe_put_user(iw->info.uid, &infop->si_uid, Efault);
> +       unsafe_put_user(iw->info.status, &infop->si_status, Efault);
>         ret =3D true;
>  done:
>         user_write_access_end();
> @@ -278,6 +278,7 @@ Efault:
>
>  static int io_waitid_finish(struct io_kiocb *req, int ret)
>  {
> +       struct io_waitid *iw =3D io_kiocb_to_cmd(req, struct io_waitid);
>         int signo =3D 0;
>
>         if (ret > 0) {
> @@ -285,7 +286,7 @@ static int io_waitid_finish(struct io_kiocb *req, int=
 ret)
>                 ret =3D 0;
>         }
>
> -       if (!io_waitid_copy_si(req, signo))
> +       if (!io_waitid_copy_si(req, iw->infop, signo))
>                 ret =3D -EFAULT;
>         io_waitid_free(req);
>         return ret;
> --
> 2.55.0
>
>
