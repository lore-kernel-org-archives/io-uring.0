Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003186;
	b=DLfyNxK8rmWpQWUsFpoOABlwJpCRXsstj0dG9BLnAlGE3jdPZGkINWSZY6SZJGBK90yx
	 lOQUDk4Ps/e1bfEORUXFKTBh3YH3rAoYk5VABxLAq/C95+yymh7HYGZ6+welkIakv+KfQ
	 iH8Rx14dtAg5rjc3Ocf+SIjP6x5gG+1akeoPA4SCydWLpc/EzqyyJZ+YF9RFufyjsCjKv
	 pEvd4RsKXpOOylRB6ErFeLYBkRrC68d5gmbU6sv3hyIpzfKjkVUw9UrhS4BabHzQfOD3c
	 R9E+Zp570hHIXEsRhBfyeou/Ds1sXDBVNKZtW4xeB2HedCaC2mHQRMMNy0lZP5M7KLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
	b=Sz6x9i0jZS1cNx/ADrrtrFgSlqGWpwvRmP9c42pFM5147d6xVpGIqBr5Sizbq7Be7EZJ
	 YDl3MVUzBDdsVTU8AUfQiGZRk+PHF5oiV0P5mLxZQ3Wo75gH/Y1KQ/DuykHSmWqr2lixp
	 USl6+FxWSOErNl9xM5xbakosmszpIW67o7mTT22F/idrXNhX8mvxElqQMJ+D3nGN9PZFR
	 rEsLLSABUriU0yb+JqEidxi1yVYgXYxsvY1eE6RBk5/Oeu2+7t0kf8UcVVpUrrIOeYHx5
	 sZrioe/45BIx1dF8vv1eZTciDEZowKMekrRI5FxlCsPm7e6AwYmMhLWes2Zm7S/cOhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE64A606A32D
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE64A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55410acdb0so163494066b.1
        for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 07:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003184; cv=none;
        d=google.com; s=arc-20260327;
        b=jFaODJpe02pUu+tZDqnh7Lvt3HldoU3fkyT+KMIzEReyYiNpGMkHoDmqxu75jaCIUI
         5oAKz2lDKV7f/KbE3TsqXRvI+B2G51qouJjP2OG4+YD+BfPvC60F+uLx4x4wRN2Y+rfj
         e73a/9N11PAc6CKRXLMbZwRRuS7IoN9XjnYpqBeKYrhvCN/LgE2zSciSf3ZTccAqpFxx
         PzYNA6X+/Mk8pa22SFT4FK2el2FbkuGCMsu0Oloyr6DjO4KgI4ZC5a1WC5DZdVCOE/6u
         JQhtm9Ni5bLS3KU8TY156hwLWY7YmxQisaFvntNSDu8sOzMknSfhBB3rDe7AuqewpZ5R
         9VCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        fh=CYOxHR5HEZGpxFiI2bN1Sh0c+IGP180O9n/PXetW/h0=;
        b=CQEc/x+DoQYnI6si+IztAzMs8HIUKuw5KODk/jNlUiia8+qdCdAOEKH8UZzIXuy9BS
         6Vh3HhYn5doUnd08HM8TMFKlgyUMXwBAHygj8pdUhj3zjhROfu83giQsHQhQtRG4J/ZV
         g6tCz0UTNW4s/1bzQcn71HZT22a17KZl/0e8rz4wCqtdUr490S4i29P6RaLUQYirM/B3
         /Y24mdDOqd+B9N1gxIbNkr0Aj8lVNxU3/g2ce/7nQkdPgT92OmYHGKrvmbiezqndh1op
         oDdU8/qVgF2cZWHzU6ycdJKCvPqOa9VXdix8hJWltHqBITsHXvbdL67rXyWhfpmDlNBN
         mnOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797003184; x=1797607984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=F1Blg80iZFR8pzuqWYTeyOja/RJafKBOt/ibgM6YLtZWOc02R247H6vKj5Fk9tzEtW
         CHTUVmTAcpMhB1XGdBPulmC+Qe9zJfZAKKd2sq3rVd35i84ZbqTVArIKpKUHUQuPYHo1
         r/zHNMNITXaZ/RX3im7f51v8L5V/e95Z/10vYykXLsHdNVzMOraBOPFU3wnlrIPY2GGo
         K4c0REyVy+Dg7DdEQfwqc5i+NUiZgauLZx/9kypA2dpSr/ZSZAjwp4MYPcC0m473GWzl
         /+F6FkgBC97eA1jETPRJ/340eTF0+tgKDz2q2tPg2GBhfx9OWZD2JzZ0A5WQvOqU4zxQ
         cbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003184; x=1797607984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=Ep62BgqjCURwIkWrlvWRLFncwqYm4/bQGDmwvUw5W80blh9Ov3oDol/wAWfSjV+CWk
         zenC0J99YYoAy2fYEXwTIk47GGqUI7si6zFASFNtTVz6e/zbh+bjXNTmBc/s98+oanPu
         Owt/xHn30BQYSfk8bpEWdTAIdo045X4zHyzHEX941bLzWxVrupjJaVOoeH0nLXCXeCTj
         Vlcrs6PHDIUvTkAZj7j1yINF6cFPHrDea8lqP1bGpPYraP8TktFVS6z8kyWfcgkOpQS2
         o4S0MGOl/No6qxRsQfJyyw24q7KP8QZdQgSbtYDvi4BlzqVEdfP9b2Lw6/PakQUEIQjQ
         lMXA==
X-Forwarded-Encrypted: i=1; AL+hErEOwJaHkI4jSyVtJiR/45KpQjQ9zwkeTg3zX6Pr/pYrCr/dFXPDrHhaUAm6LWw18kO86sP7A3LM6g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8RE2+TMQP4/IY6F7QRom0yT5xBjOY3THV5Otk4qvxdIlB0gLDA
	N3rPhJUNDQ9sawbroAEqNZRo8Omeo54/AF5U9oSaAx9IUDUZWMb/1Y/sBiLoEC4VzSObr6yant/
	M0xeMy5ple3q6YBcHwsio5ijHSLXlJfVcWlew1hkO
X-Gm-Gg: AZFdTZdHzw5z/O1Qv2WLwGEyTW3/gHURPFLeiaRSina7PHVHnpSfhmeAU+sav8ovLiJ
	Q7F9VjtBKj5SKKl3k+KF4xKK+21UhiyP/sq7m8aCjMMYaZfNl5D9B9P2iLb70a24SwEmko86MCZ
	v+l2CGwun5U6PLDv/0Vvjg+Fyot6jh2y5lJlpHo3DoJaQLXdjVeU3f9Obx5WPLSt2Pc5ZQCmiUM
	STEP2/jWhbfyDl0uhN8NNp6qUW7l1iWvs3Y8Of9CoTXUABavfNyM7LgtGcOFqDDB3bT2XY6uqMn
	lAb2OvyNsV684mdNEb/CmtXLCQJmEL2XcsCzXu22YdqZ8niZidwnChENJ/TO+cxZpwuDBzKiXpy
	ohn5cRvboLdpqpQFWnSbQGnkI6neMZdOE34z0Xuvpau7hiwBoWFsaqF4z+Cfcq2QQXnUxu4H+Wf
	PKVewjXiT6jYNmNCmdhxd9Kz+5Zb6OycQw4/4akNswzvpZmqWn1pnNcZEabn7tHi4ZrRZBl9ru6
	2M1bUv6CesUuWyrlQd87G/PmDe3q6L48BqCEpiezjT8ENet1NSzpVEr
X-Received: by 2002:a17:907:1a91:b0:c4d:2f6b:435 with SMTP id
 a640c23a62f3a-c55d1145e06mr243311166b.18.1797003183654; Fri, 11 Dec 2026
 07:33:03 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com> <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
In-Reply-To: <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 10:32:26 -0500
X-Gm-Features: Aa3M54rLwQmb2uP-F6HoUOIM-gJLZPjvobrJ2xVT-fVDfcC_IBYqb-kTx2tAHuE
Message-ID: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: Arnd Bergmann <arnd@arndb.de>
Cc: David Laight <david.laight.linux@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> >
> > If we could make "runnable without an mm" compile-time enforceable,
> > then I could get behind the static analysis argument. might_sleep() is
> > a useful preexisting analogue. If might_sleep() could be made
> > compile-time-enforceable, then we could make the current->mm check
> > compile-time-enforceable too.
>
> I think I'd also prefer a compile time option here, but perhaps
> one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> turned off in distros and mostly used for debugging, while
> CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> and by kernel/configs/hardening.config, though the default is off.
>
> I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> itself, as both the current->mm check and the object size check
> deal with runtime detection of usercopy bugs that can lead
> to data corruption.

Putting the new check behind a Kconfig (that generally =3Dy) makes sense.

CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
on failure (and its checks are more expensive). I think many
production kernels will leave CONFIG_HARDENED_USERCOPY off but would
want the new check.

So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
EXPERT, default y, in security/Kconfig.hardening) is probably best.

(To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
which adds the current->mm check to the nofault helpers. The nofault
helpers are meant to be callable in any context, including without an
mm. So the check must be there.)

>
> > +static __always_inline bool uaccess_should_fail(void)
> > +{
> > +     return uaccess_without_mm() || should_fail_usercopy();
> > +}
>
> I'm not a huge fan of mixing these two concepts here and think
> keeping that in the caller is more readable:
>
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, u=
nsigned long n)
>
>         might_fault();
>         instrument_copy_from_user_before(to, from, n);
> -       if (should_fail_usercopy())
> +       if (uaccess_without_mm() || should_fail_usercopy())
>                 return n;
>         check_object_size(to, n, false);
>         res =3D raw_copy_from_user(to, from, n);

I agree. I'll fix this.

Thanks, Arnd!

James
