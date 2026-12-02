Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229835;
	b=kZIDO9hFP3PzDEJzS9XvrKnJxWt+oSu0owZ3K4g5qG2jIq/if3c0Y58SiFy8RjzMZ3p5
	 C63mUZe9ZOC1+Vf3stJxQc2vYVx/nhFLBzMuN04p6UM527zsg7FeB9Lnc875VDXYzPMCl
	 iubAYn+i0Jv2OUPkZYg9oAYpu7/ejiR1Euz0UjMDD9RKRbRG+rZ9M+2NICcnTnktM7yzV
	 F7BNs+CYqHffzxMYX2aAjVjrzbWT97V0j48y9z/4HeLTLiy30+/+bYKO9cBBItOvqcvqC
	 SYZD7OvMIyi2zdG9MA/HAz5Ce2gjVBllg6ZC8EsIOdpetT4ZE2AFFf3HEdc3nFXO+TQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
	b=FdVEpTmKpS18x+6dWM38IGJ4VyNpYiwBn5dSc0Ah2FRnpskBDuAbajB/XDhKse4Rhf0c
	 LPcTbJ1vffzK58wRsJCzXiyi6CnlOt4OCfsH7fjZSMMJznb425SsFZf+HTqylnPSAbRpO
	 Bdwg+4MrCIkCc8vz1KMQHh5vomkEsnc2Asg4A4mxF3pS6y2rOAOg8JhDlVe137/GAft8n
	 yjPDTt3Ty6aAoaMQbV90HiS+RkQApxuj0Hr86ajhh8V5NAL67NNrMn5T8UE31Neh+1ngx
	 xThILRTg610xxu10OisNkSPGhpFmkTg/Er2GlOAGKTAayJY91WY1dM1mH6qAMjh8Lig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFE2606A327
	for <io-uring@vger.kernel.org>; Wed,  2 Dec 2026 16:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFE2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2266011666b.3
        for <io-uring@vger.kernel.org>; Wed, 02 Dec 2026 08:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=fDwjvDM0rsMlbGRaf+rKt5Of2QSyEn9I5IkPDxO/12aw4iX4Zarei+oiU/2JrWV7SL
         wnMbMKPrFc+TxziVAzV9fF5SN3uo/QZAs7eAXU2p62DJfeofqmKIL22+nGI/pcWETmT7
         UzDh83lFp4BK/rxNskXtBaO65Jb8osEU6XGrFSxcBBBmULqMLT1D+oiAdIApiRU9yzzi
         K+3V3tDff5K/XU0Fqb+SJDXRwU32q9Tc7g42VmNDmOEAIdpFWAz6LdQwUbM+KWnXSEty
         fUtO6bwo2CRC5Ggdi1sWW9+g5FZfihh30nr+mqXh7Yk/Rh99AczWe8ZZKqF4vRUr5/q7
         kx9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=Z0eB6PjT4AfYKqUY0IKZFv29wghseO0xNw6fKh86R1Y=;
        b=QyeoK85AXs6fmcgGWVK1g39POFPOFwjyG89RmpoD7Il18NYid6D9bfNYSF5I1d6Zg7
         kBhnPgiMyP0sE6C/mlqWd/CyuwlwSzwr0VjmN+mVUODWN7UvCdJyF8J6G4MgJUQ/7ZLR
         hK1jwINrQJwGwSO9bQuXEkj7oLRpBsXPSu2BoE8ohKDv/IgMnSYwZ2cUUbm94AlYGGMU
         L7oPRKJgBCgmtXsiuEKdbeUQ+PBqrMx29GlTXNYYoYsOkATqDFkU3xrEEx8Jg3DGjRKZ
         KQg5oZtzAAFpOUA/oKgBd0zskhBWYDMalwm9Lx2BC6LpN4JkQ7IVADb4AKdlZh9dxI/J
         stZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=MQXqIfgWuVCMmX6uSlsi+8JKzunrfoNeTgWeBGBhpFXgei234XPrJVy1CP6B8XtocU
         evX4lvF55kBVw0Un+FTE8wjhfKliChswcuYXepDz1Poqy+fk1T0dYGqIzUji12OawT/p
         EXvhiI3iTtSYsRxZIUTBJ4e5nXDOVOdosAX52MLV5dJWaj/YfMBdBDDEyL0IzB0HZemu
         vkPKEpVVmQOBimsr92D7ck8fs/Nn06PaT0D3Nj9ImROoE45pZp/TADYPzq4LkT9aA2+X
         6XXH9mZSrn/6LqsS/XdvDuRiEjRwsz9T87ry5OAPxg+q7B+zGZBm3jY2B9C+2TeRdNGy
         ulMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=sKnfWm8qLfaKiR69O3ttVv+1y7GnSDiB0p0Zjlqr/WeRGOTyaZ5Krq3Lxzy/uZj7EG
         +OoqLIeaqF3NDliKRwuEXv7eExM3mOAQ6fTZDBJAPtXF7p+pOz01YeehwDuVpZNZxsQ6
         60Y5uzy241Z2aokOh8FdfVI17BkDJxACDxcWfwqm2Ewa4/VTVs5GSW1Wm6VKBetACS2A
         FxLHo62dC83deCE5VvSxAdzWP3f3MGi2/kMT4E0Kxr7Etpi69LppELjp7SQxVeuhyggl
         Eo4K7DtYK1cC2HSkky9S0VxRFIgw+aTxOcW5qgYuxlNyrLgvDO7q7/IMTGRb1UFAAhqq
         MDYA==
X-Forwarded-Encrypted: i=1; AL+hErHrQLISwwlZ1SniC49hfSVpd8vZKfU0EPFyfhX4vhs0wv5aXYh02acu0iqNrsQeokgEA/VSMxwCEA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8SLp3mc0psfEhEOWews99EOtZJYSDjsNl9eIq5ok8tjkPgYk4I
	lILbUZJ+JV2InjsHdn/NLtKEKAoDn2wQufVEUgAQSgWygYNBgEPf9+c2jAgpbIj9iZ5PiCttDKA
	J3njt8MvMyRql+qquKkEDuGwL88Lh/sCrK+BH+/4i
X-Gm-Gg: AZFdTZdSmz+GzfRvXrCFfiXOLo5Cz2KKCNkTA3uRxAJ+h0txV9TLnPcVDxu/1VY3YjL
	A0V52RxiAO0VQPQK1CtH3ASWtbouhD9kiiC17fmSp3vpmVT7VpesUWXk2246JsCTuyEgXFYGuOS
	thNj83/zKCgoFXu45Qo2TBxrexqbrnqTsseZsPxHizvJjhcLPLEY/yEnLp9jcK0N0vL3l0u1Z4r
	NEd19KwAb3A8xFRVZTLZ+pAW91GNGXC763Z9kZmnL2IRSHvc7M/6gCKNaJAD2RsSnTWTeoi3OaT
	qSAdSqBWrmR/xjvCbz1VtRFT903UrHbOaVpW/RfUL0VZE3+9WR+ecBdEOpPqfMozYJm4rNPTlCw
	RUkoO4gkBN/3CkIyCrrQTdBftw5f+MbuqT8bcmXaDOv5aNipiKS1c3h2H3K4b0rg5ympCwCZk9k
	KTJ2Anb0Nh0Pri+2bwD6JxzF1lF+3pFHzTpbGDBZOljcB69mzRYYoghIRCTEDMilK0VUAvuED01
	C7BR9va
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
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
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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

On Wed, Dec 2, 2026 at 8:33=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
>
> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -             if ((unsigned long)str_val < TASK_SIZE)
> > -                     ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > -             else
> > +             if ((unsigned long)str_val < TASK_SIZE) {
> > +                     /*
> > +                      * Synthetic events may fire in any context, incl=
uding
> > +                      * kernel threads, which have no user memory to r=
ead.
> > +                      */
> > +                     if (unlikely(!current->mm))
> > +                             ret =3D -EFAULT;
> > +                     else
> > +                             ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > +                                             (const void __user *)str_=
val,
> > +                                             STR_VAR_LEN_MAX);
> > +             } else
> >  #endif
>
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you a=
dd
> a helper function for this?
>
>         strncpy_from_user_trace_nofault()?
>
> Where it can be used by places that do not care if there's an current->mm=
 or not.
>
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Hi Steve,

Thanks for the feedback! Yes adding strncpy_from_user_trace_nofault()
would be much better, but I think I'm going to drop this patch anyway
given the feedback on got on patch 6[1].

[1] https://lore.kernel.org/kvm/a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fa=
stmail.com/
