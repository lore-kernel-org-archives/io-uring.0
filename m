Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009666;
	b=Kk1LwbPT5ccy+w1Elu1iwsQX0y0oOv32l8u1Olvhajj2/1IO1ki45pvO6NZhH1xc/oMx
	 k2Sqj2c1oJ6atWAH2v4RB/NTDg0O7GbvaTUj/r3dSx5UxAYiLU5bnZErERoJwiFTW0QN1
	 0Zxt0+Jx9MnI/QuNNHEniaQ0DnyeHcK79yDPXB+LQvmlhepJs879CwegXrpbDqvHpTOXW
	 hhJiAJoKVVPLbX8yKGu6mugQNKxvfdsAFIfuusVIKtd3KORJvK8YqAlmcu/xveyP/n1E6
	 V9I69o0E26lMLLZD/4Ypg1Fj69DdGmknlF5qs1KNB8DBG/Q4bvUyCCzZJ5je8twlHEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
	b=0mLi0hg+uBfKEp0MV585pC8R8/I6Sz7tn+qq15nZbKoSmV/oaHvvHoF9RB5UW1AotEUh
	 BotoDJo68vVJ6IkkzpNFPzOmU+qSUCNRJv4JH9ltrwxgffl9IKX/odZ2W9guVg3KSYWXD
	 Gv6pj/jH0c2/MQBtgNO6dQlGvFWuMv0JX2IlQuZmOjW2wqAOzSkRQT1QRhFrcyCx28qFu
	 YNuzPMCazrXgKyV/LgyV1V7+TIul1qaNPvFLfgJ13qEppcLutrDWr54t+VEIx20nyAmm5
	 0qYMOEOpLv3eLF0+cknTpRQ2TZVH7W0NEfIWjPOqjpGgv6/RR+5oWXjvl8mHNMDUh6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0988D606A330
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0988D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5272b99fabso161995766b.2
        for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 09:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009664; cv=none;
        d=google.com; s=arc-20260327;
        b=dbRfjaTpA3sJOc4YQhIi1L3wI4XUZjSC9BnMuzMxZ7W+oPtSjrDuCQpS5hSNm1kC/V
         R0sxXAnJOdaTdEQx82EsnaEDUzHlMTiphShY8LaSdGstYzFqicMrwZRS/dhLkgJ8Umz7
         C6aZ/RY/9fSrognPpuidpr9aN5L/lnItV1JigLBUj2YaXilaGnyXixT19zurzpd85BV2
         4M/mLF4BsVftIveHfgsWzUm2gfB16i96hjci2QGQCAnlj481rWGQPODBeDrmgLsYD0aa
         67ingUtdKBE8bLiqcfmKCkdcRLfX/9mk4lzALKH70TYN6pGuQQEQR7iMviCR8MnLDjTe
         VpqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        fh=54kSRzfRuT1HhR3rdS3eDlt94bJyFI5fPJ9rlsFvIto=;
        b=fN795qgqGod/r7gb1GKxChVPzJ3Kh55ac7WK8A5VCAcOiUCY6WK7ZjfXQ+PzrGYOST
         8htIEjPrbeO3NGlrRM7ERsh+b7bAmKeGjYhrQVFj/0XvIJJXXOOF8qy2/KPr09sjs8lF
         qqvI54prhr4+tU/aSR708AgejET9kI5L6rLaX8rl8+/GH1WxNZzacIyAYPN/8Z7FRAYT
         oh4ecWa6KEprLjfGxRUQN2Lyr2OaVAXtPPocUTdAxych96P8b+bCRWT61C/rmYsZNfU5
         PPwkMc7BiyHkJ2H9st4qYUbeoU1L9GIGcJPZOmti6hF7D/Myb/m2h77p8/S21BSS7sZS
         3F4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009664; x=1797614464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=nVPyvtLZwdidl3yU9FTvZPZSrVTx8GyReQ0r85GRohFbyfgcCQWX/6sorhOdRVBUuM
         fHaU+lKbaM24W6AuXcMeU114WDlHGuMlWu8tep/PGyXRuC753b7ADCbLtd4zP4jpMGAr
         UW9hyzJKxtp0FA62997qGVpxAO6vJmWWgj/zJvpShHm2E4EElRNGxNxeH/x7lwi34Zvv
         QKZ+2ceKt/UpvaGS/RoqFiGaUaJ8J1vyyOWwYVBNJxytG8pwgV5XcEmXo+4urRFJZSQe
         HXAbXe90/G3cOk2s9DADQLqATEMuiE7TnxGK0ASYC3/RQuOIqo85WzrIW3eza+U6zMl1
         nn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009664; x=1797614464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=d/TCMtuU0tnM1LZf/CrxGypw1AtbMdP3ylVk9ZxDQm6g6Sp+IRK+hfu1cTT0G/nnX1
         Ul3ylG60xN6fdjzdJI//R7bZAGvXbEGNGDMMIimCKVC5xbvRZeu61lxmI0+BXXF5wVyC
         hTJ1E0bFVlva27IbQt9Y2rsiARxpEgqhp6l/YOdxrgcuMHyjAImzB58XcN2M7T897WVG
         JFSs0xppRzSjZDYn/2shxsPeKsr0OBH2DWBR+wPZV0+rGHGLvHKZvwKxRvGdxMLVesdq
         QkvNlJ9OEyjcmQ5DE52kaS/vTyD+R/GQNaegNcVkFWBnfRohxriG2a3B8YSCX1QeISiU
         eaXg==
X-Forwarded-Encrypted: i=1; AL+hErHBu/7XHB6VJXxlTJuR41ZZUrT0dpE0VsA+QVUynGmSu5JfH6psDbDGm+yunIQt6T4kn8HHuA8qSg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGImfE3seSbVfz0LOIrQFxYGTz6BrRmLvDJ4m5cHqH1w7D0hTmW
	BCT+dnLhHdexppoigfPLqqLH6k28j33UhxBrTrHVK4/d6h7VElKXeOrul+YpyG8fr8k/BKKzcRC
	mRoExYe5vwD+uRFv7yeukAHcoBaUZcWV4Bg8pJ3fu
X-Gm-Gg: AZFdTZdx1yLtIyj+gGtvh8d0FZXbIsLLKxIwb34u9XysWJI3CLRyrPswLRzpwp70Euo
	I0zTMPyl6+M58n/0e3JFUsTB+k3SvnpuR3S2cvdyc55wIDgSBFG8rBhK7+rGcOHSL1xVwnni8UE
	sZT1HmHlDJvGa0H73P3Bb6vW2r2TzvfL0usvE2QtrLxB1Ur5KYQnEm0s+jniMezateK1hpVWREu
	//JoW5k4IurHeGOvOLP5ovdkE6yl620nQklBaLRQhqKGhUv2zqnJ15QDJCeN03P0ce70dGUfLpP
	u0iE4e57JdG8ZkbWZY8raaG566MqKRAYvQZwZYItTJboztynBhTXfw+ct2ysKmR6DB3o5Ontxdc
	r/oiFch3vgnfMm46W37q7evNZ5pqbMmZnktuN9iBdM2WVgirs2Z3iho/pSiAnq4qHtEB0/WuFsp
	2gOHmzyTNXBPB1oDETZdvoFk9AzcL2AAQQDwPPJmBzF97pT9VrFreNocr/1HFiiOkSWfL6JZbv9
	sO9wj+DvHQmmSkGZBiWHrjsNhhZFf5sCw==
X-Received: by 2002:a17:907:3f96:b0:c55:85f4:842f with SMTP id
 a640c23a62f3a-c55d11fe36dmr222304966b.30.1797009663642; Fri, 11 Dec 2026
 09:21:03 -0800 (PST)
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
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com> <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
 <20261211163818.108a6263@pumpkin>
In-Reply-To: <20261211163818.108a6263@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 12:20:25 -0500
X-Gm-Features: Aa3M54qsjHjxTqzYDoAfcbGz-mGBEzhz0uwi-ren1SKLZ8ymQQYO8R77pdsZHUk
Message-ID: <CADrL8HVhn9aTT4v9-QuAfbRbyo6M_iAqBAym0xDwUEtsrUHfSA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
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

On Fri, Dec 11, 2026 at 11:38=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri, 11 Dec 2026 10:32:26 -0500
> James Houghton <jthoughton@google.com> wrote:
>
> > On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> w=
rote:
> > >
> > > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> > > >
> > > > If we could make "runnable without an mm" compile-time enforceable,
> > > > then I could get behind the static analysis argument. might_sleep()=
 is
> > > > a useful preexisting analogue. If might_sleep() could be made
> > > > compile-time-enforceable, then we could make the current->mm check
> > > > compile-time-enforceable too.
> > >
> > > I think I'd also prefer a compile time option here, but perhaps
> > > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > > turned off in distros and mostly used for debugging, while
> > > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > > and by kernel/configs/hardening.config, though the default is off.
> > >
> > > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > > itself, as both the current->mm check and the object size check
> > > deal with runtime detection of usercopy bugs that can lead
> > > to data corruption.
> >
> > Putting the new check behind a Kconfig (that generally =3Dy) makes sens=
e.
> >
> > CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> > on failure (and its checks are more expensive). I think many
> > production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> > want the new check.
> >
> > So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> > EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> Hiding it behind EXPERT doesn't seem right.
> Isn't that usually used for options that are likely to break things.

I hid it behind EXPERT because the new option would just be an
unnecessary extra decision for most kernel builders. It's a pretty
obscure safety feature that kernel builders won't know if it's okay to
disable.

But if you really feel strongly, I could remove the `if EXPERT`.

> Can't you just make options like HARDENED_USERCOPY enable it.

I suppose I could make it `default HARDENED_USERCOPY || DEBUG_VM`
instead of `default y`, but I quite strongly prefer `default y`.

James
