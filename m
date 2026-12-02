Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235287;
	b=O7psDbT2eyXpdjcao/ibhsH+w2RBxRSvFIT0ZsCdFgSPbIp+sIRUwr6xAjH8lmK6GXmJ
	 lAguwYvJw1D1fujKCMavyLlPGSoPqGnm1AGe3TRpxsVXPa6WriBEmvLeFfuzc9UQHB75q
	 l+qszu6rsp9EnGRwXak/dnOK3gjtio0g7g527kkhye3tGG0nxcE5KWQDi0kmX/ny36MPv
	 rsEx9UEcwrVGjXiErtiJgo3ym/gYxf2SmcKn3p/z54eLPnXHatgbnc+Tcv76ZDGUX8f+K
	 5dlnhsnvpMY0o0IT2DhwGuNH+WjbMSil66IS5A2cnE6nxyuWCXHGzQM+K0szy/a26iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
	b=LGWeO7TRLtBcJdI5dCvfMo5o3poEPObB8HPDSdPpr2e8OCB7dORihjOVv/pH7PHpOCCF
	 1+Pz22hxkZXF7GOg71m62hkk8rDNrCxdb9OJ+OZeZxw8tmqd12WHmWB/85yI755FTlVlp
	 WgMLlSdn8ZZs6XHLva8T2XhlT+b1DSPpA2F+grwKTr4Q8l7q4fz6U7b2AJC9mW/IKtCoI
	 65hPDk/oQJnoFvnu7mUHq3N4IHl2h0TG0jzzzIaOEAKTQMaLnmwLlt/d2Ydcnu2jmUHgz
	 ic3uWiVZioII+u0FjUyGqcQvHQyGuKEMRip3MEmxINfimcJj6Wtcxzmdtit8jQJw81w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9BC606A338
	for <io-uring@vger.kernel.org>; Wed,  2 Dec 2026 18:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F9BC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c515369b627so1533506066b.1
        for <io-uring@vger.kernel.org>; Wed, 02 Dec 2026 10:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=WDiZXjDfZS/7EDE/HDrDyID7COo6p3RWCO0elz1S2qi9Xftnjp8V2Aal7/3ExzZJPM
         XGDFIQ2V6zkVETYGFs0xbQyBbHHNevmUX8Sav9mcIIqLS/LwtkTOQR/nX9CEoEWhOosE
         6jJyKiXx8zYHMx3Xdku1XXqvWNBELQ/GARWE4wCfoKmOl6w+9/4KW98zZBWXwB9CKGlL
         GZ/9WaU64p/OoWtjuyhncq047DbtyLpS5KUJpLwugmydIN1/cB1qBp3sJORW6sTqnOUY
         XZ9Lk3UUVwDoPsXLa+G86M3/sn3q5kuBQjUJgOFXYAApLMwev7/8iKXO4XklZ3pIfw9r
         eq2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=jDmpt2Le1NxUhVFONWVSw/1WCQLD42l6djE1I0zeVr4=;
        b=gXdx8ATr2lFUn/NTow/enh0wsrWQNMSA+HGpolRYt3wnDCcXLxcLNztcM8oer5XtTY
         wk+HRFsdfaoYIYzgKgJMjvm9HjXIanZt9VuuGsgKt67kK6gCQWePFUbrio2qDQL1B5XF
         Vgd+loSu/G0Gy/IluVodocRstwwUJIBt0iA9E9jpZ7U3cWH5nvd7DSzU5fwkRiuOs3sk
         xS6bNmKPulC9iOJ5EGHAqQqbD22mc5ogq49v3G7Y6rFKGkQ73zd0inosbiZGMaqkzCwk
         xsbsdag5XMWEYbpZfl8VWaKQzdQoDRGR+Z3Dn7502bYeUUPeMD2BliSFx3AxEUt3aKXn
         DASw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=HwNg62a8TZof+xIkHUpS3c9POLexjOwTiwkYtnu4RnJq/DkELuLiHZ1r9d8NrRdHll
         p2+LFkY/ZdcaX1+TkXhoPxXmbXVx4rb7QpZMeV44nsK9ftmh0AV1c2/QYCZNwmVJ+E93
         DV4wqNqkusiL400pr5t+FYedLV3+/8ycyKWTxXjIPiaAGRUIdFW2gNwi53rR+r+otbrP
         3QTIpTZ2Vpp1MejnFzaQsTl9Yilz2QYkG2sEdPsm9Dg/VZJYtFqF4ns4OWehrxDmTdIj
         RjtMiS6LFusXMuMlxH439JtgS1oQv6Qm8lsL4pXS9RBqAZ97imAJAYcAZTDZLvkZisKb
         cOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=EeYoPjTFwVyTwYq8ZxzUSEk6H1ygv65uw2O2d9QY7mfx0h0Yhf4TjoyZwOsgoC54h5
         i0Ounik+cqwkL7FKXJFG52Oz0MRvtqicOlRwSZ1UCr1bRqE//xgOIgxis47xQ8KfnogC
         86ZDgHF9R/RCr59Bof+ZZk7W56MIXHlTfab6LLQlTldsPm2FKk195/InahXEL0CS8gW4
         Jmj+P/CgQVaGsUAfzDIba3Tfpxa3PqE9/w0xecExjA6rE45Uaw0Wa9BakYGmDPVMfXjG
         PTF1DoeAqesRmmnS3bzb5PVA4t/e1qw8vyw4qLSPnwy+meYVRjzQgHCkunKWWoxTg+YI
         Pqig==
X-Forwarded-Encrypted: i=1; AL+hErHH3eCiRwKyGtuUqg/Hp5Sa3LdusaOuYJZv9sH9gvyjBcbVUWR7Woz7Pvx4S0lidKarOZtwyQvi9w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+mRCHjthc/7BR/XdKRyfrhI3VZjKeZvePyKR2fV3M19BtPgfKZ
	LHkfHpDzPCkA15pdAeRTticwoZcgNHG9AwIzfg1kishvpzCTC1u9Aru4dhSTbwkFkCV468ev8vV
	ZI/hjuGvA1xQbyp3cVI8ubUSWJKGj85eaOLX93h37
X-Gm-Gg: AZFdTZegoRoaexB6EnWqvBplAN466C/ZY59Ce/ImyrEehzbZhgWiRH0t0j/bGb2mBbl
	ZFeKPk9PDW/mlNXd486hHybMmKqlvgFmXIHA58UTYQ3zU1Yf1DhfhcZLBDzLuKTOktnRL68xRab
	73xhDDIDctaMl/hFPS9Mu0dta273s8vwCE69/1A8VGeVHDJ17bc44G4O76/WMMvlHfw5E86YAAX
	cJhGOLmb4HH1tks6H6vk9sICsUdWmT3h2xYGqlx4/GHglC7yUsYlWvHhkJOMf40QjFwrYrJlVom
	Tu7eq1apkOviTRCEWOaYEa6+Aki1CKDNzYdelVWOO0OlrM5slBF91zv6RgvJa453VBE6Bc6kNIW
	GHHFxmcWqreZkuFioiRmQ6IBewY5p8pVqPrhiQ9N9YNtdPOetd3PUThvWTJUUwhgDd5zUJmvqDD
	Bt68CQ92UAVRIuQmPGnSDfuROoE/yFZN7s1VgknynvFqdqGA56ogxMvgfkbGV5+D91la0ijQv1k
	Om9rQwr
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 08:32:59 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > On Wed,  2 Dec 2026 02:39:14 +0000
> > James Houghton <jthoughton@google.com> wrote:
> >
> > >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > > -           if ((unsigned long)str_val < TASK_SIZE)
> > > -                   ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > > -           else
> > > +           if ((unsigned long)str_val < TASK_SIZE) {
> > > +                   /*
> > > +                    * Synthetic events may fire in any context, incl=
uding
> > > +                    * kernel threads, which have no user memory to r=
ead.
> > > +                    */
> > > +                   if (unlikely(!current->mm))
> > > +                           ret =3D -EFAULT;
> > > +                   else
> > > +                           ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > > +                                           (const void __user *)str_=
val,
> > > +                                           STR_VAR_LEN_MAX);
> > > +           } else
> > >  #endif
> >
> > Instead of adding all these crazy checks, and then we need to play
> > whack-a-mole when we add a new one that triggers the warning, can't you=
 add
> > a helper function for this?
> >
> >       strncpy_from_user_trace_nofault()?
> >
> > Where it can be used by places that do not care if there's an current->=
mm or not.
> >
> > If you are reading user space for tracing purposes, it may be done from=
 a
> > kernel thread too, and that's not a bug. It should simply return -EFAUL=
T.
>
> Is there anywhere where it is valid to call strncpy_from_user_nofault()
> when current->mm is NULL?

Yes, tracing is one such case. BPF is another, see the previous patch[1].

> So the check could be moved inside.

It can be moved inside; I'll do that in v3 (same as v1). In this case,
it will reject the uaccess, but it *won't* WARN_ON_ONCE() given the
legitimate callers.

> Unlike access_ok() (and friends) this is a slow function and no one will
> notice the extra check.

Indeed.

> Thinks more...
>
> I'd also have thought that kernel threads won't have anything mapped for
> user addresses, so the access will fault, the fault handler will see the
> flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
> instead of trying to fault-in the missing page.
> So the extra check only affects threads that have mapped user addresses b=
ut
> don't have current->mm.

With lazy TLB, kernel threads *do* have valid user page tables. The
user page tables that are present are those of the last process that
ran on the core. We can't really get rid of lazy TLB (evaluated
somewhat in the cover letter[2]), so we have to deal with the fact
that these accesses are not guaranteed to fault.

[1] https://lore.kernel.org/kvm/20261202023920.595207-7-jthoughton@google.c=
om/
[2] https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@goo=
gle.com/
Please see the "For comparison, I also measured making the x86 lazy
TLB mode eager" bit

Thanks for all your feedback, David!
