Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796918150;
	b=y8n+Ja/2KcZ4/To51YaWhvMRlyTDvxNeSRlYG/NV2sdia16GGIxdfDMMNiEWTPIpRWRf
	 Ch+/JKovako0P9kl3Wqu+twGFTCiDzloLD1LT50OEwQ5OpoXBgLHrnzebpt/pm4NQ3854
	 WmWXv2NTmaCAVhKzIrNxqPZVvNEqbnV6qILKoLvKOqNJmJQcL4qDNiDNby4h3KRKYfTpJ
	 SfdhB/ZdJrfs5zlBihcDjPXuMrwbPAGQUr3XpTYs3BWzR4uxcQYWt1z2BqpaDmIRzwx7J
	 siWzU8AQL9Dg5ZLiJzGd/0YxXp70O23zTzKIs2/zKUYrE0J82OU9Mkl0Pt3FdgwHUPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
	b=ial5bSOE3TcrD5daMqER6f80AsAB5M+lIVtsL+oxi/Z9kjETo4FG9oMZXDRvGKBmzMZd
	 qL28Fly52IibtL8Jtwe0nb70LlAY1s/qcuq1Q6bHNwENu6p+RoIpBxCiOxEtfkIJja9se
	 mLKQDxp4Uw2amxwyKybfArsySMOUqeJeXAZv4xjz+wUl1MRzlhmcvXUtBkz3d48Ptad9G
	 LlWsrX1Scz+tvFdHHVhAbMvtkHuV3jdu7zCKZ7ZmaeQIT3KNyB7kMChSEOTjaZ9acvUCT
	 3glsvD4YuDv56uRMYLEeFcRUBQgwtIP9QYDf5W65PHbcpIlYS89rcAMTOOV6gJJ7/nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB;
	arc=fail smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA65606A336
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 15:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA65606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ari06EuB
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5552e47aa3so333297966b.3
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 07:55:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918149; cv=none;
        d=google.com; s=arc-20260327;
        b=AW/cB9eZsuOxWS4doPyegBnsjcYILBwz99Ha9FY08zkhWJgY+Tua9TFMgLfH9F1FZc
         hnMKJBX7qw6ePuuxoUDWJ+flkiSONl0/hjUHogtc6Uf4FENd+yuyRO/VEJ1DdBLhSgYb
         sOii1OG6pj8EHIt/JQBZXJFeKRdwXimhskeQnsARqX0hFNvqaYK0lzKBr0Y+au1hLbZ3
         o+drq/WTNCia9bti+rNTovsTBnXsu+Qd4XvzUjty/CfFyi564Gexi0wlN85i+kmj8wth
         zkW/cx6wxq5xkPSmdah3nbXEKUMWqVLNBfCCT3WG/KC2RixdgIvwmmwdgqKycx/d3BsS
         CrSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        fh=Ephi3noyksOn96og3eYeMiwW2QZTMnrz0+GxnVcEpGI=;
        b=PKSN1CTIRNLo9JHzxj+H1qBIfR0vOr7b5O0/RtmIlPF+OfMeeUOwDrGhbEzaHu2RdY
         SuC4q2yyyKxbvekExryX4tFTodp4uXAdspRyBXooLI87vSR5uD3RLclXom3++zQCfot6
         k9WZeJtlAViMTRpXN9pYxcCWaMAuSzPqLkOj8eOL+po1gZ2jcD2/No3M6k/Oobma7O+b
         ZOp44wIG/oYEuQpdVb6C3RhAle9Pl4gPiOu3sIdGuKuuZr0KURpuOQLDYo+FIyl1uS5d
         NDqPmXShaF5bDCwsXxqPJwZhLZB5ptkGamqjYlEZN9RcMiJ0Vj4DzS08D31PeO7stsW2
         CXsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918149; x=1797522949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=ari06EuBjftn48efT93JjEuTj+0ggs9/G8BTsKevIg8DSLKw6aE8vjD0ZETaxQkU1K
         0oogiivGXWQ82/g8EsK0t0ZxiIbJBwUUIUzTWjmUGao97viUraFb2VoIa4x+A8WOnyZO
         BhEnGGgTsHu9JksARYOcFHEcPQJchuxsceWy+gtZNMY9XrslrxwlS5qjxqPZ/PCPzRNl
         Hj8Ui/HLwlp/1nHQ2gqAFbN5SwCFtn1DqL0+eutUCpcZ5UMC8yXHjQuXZqbY0g+ZsgXH
         yzszYqqQnK50BoyxE6WaLqFqBJ+mW7JBp6HuO4LanoX8bHXduncf4o6vz4W1W3XKj1GP
         h/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918149; x=1797522949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=MAR5WeDaQiUv2flm+6yKtwgtH9PblcdfTUC84I1tW8q/IJk0XD+KrQ7BUO2CBj2w99
         HM/mffRjGE4cjWTKJasbQSsUJggy1Hx+J2Ngf71dJTWYngpRxkOjfq5K3IPyVSwPP3Dw
         NTCkzueXPva2pClt8F3Tkrw+XELp72xfl1COUGv2j/uKS80ml71DvrmdUVEW/puQiO4F
         yFFrwlNX380C8apxz3iOJW+oHdzeGcJQfcyB638r9Ety+weS7lh0LBS5bRrWbt+qA7AR
         9dycO3roBjcFkOen/616eau0TpPJE7twKwzy/ozwBy0hNMj417adkmBTNxTd/y1CInbQ
         N1Lg==
X-Forwarded-Encrypted: i=1; AL+hErGVlxkLLD695nD5RtoMqUFLuXWS+iqJvmdcJCNiETxv33ZL3nPhFoFh0dwAsMRcw+UGfjrr4uVg3w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGyyyrbGobEtUpuevllHarQY5advEBpfQpZzMMWqdMzs1PSlg0I
	gbScP/wcLTSBvJxH0sYLf32uAG391g+njyhyVr23A/TotqcGE49tulQa4BWGrtXUXt7hQQGnSwz
	y9i8e90hJMbC3EC/VczGY9kQMZCSK6BbUxfMINDj+
X-Gm-Gg: AZFdTZf4EA+xQlLKx0OMUjJJjPeHgosVi/0MC8g458IzxYbT0PMwNJU+HG7l7TwcmwI
	V73+8bflKxTSQZdF1+o6xJqrQFhz51Hd6xmdwGjxcXQaw2mRetMcgxrTvb8bdqV3wmclVZAuuaF
	7iamjdocHpu9ONboIbUr34Gfjzap+Zx+wiIsFuIDwpIk4JIXrA9uGX56i0g1Ku9HoTsyEx2+2iP
	YgxCgfVwgNwrcapsbUsD49zhhfJb2g0wJj7xkXkHFVvJp8wsife8BOOZx3czv4ftSXVyp6o2YUL
	h3AJ5S0Yro0kklMz/BZZhK5I/4iAah5l8MnKcoFCaZe2dqDP78vjMtRIfIJ7D9itk5BUjRXBMBl
	mFWhNmUwPaj728b8fMTO7UeOjWNqhl+FdcO/cKoOMKR8NQ1CFjVzXDqhgGx3boQPEM8CXjPHWBW
	sF+NAbbO5JEOUenv4rnOXEXLZHM5ts7cs+7wcYp3psacQ7oiuyCE3w8BfIpD/usBRsXJXfxdnIP
	RiqveYRNb3Z6p2dp+ynp+W6/AGeRHNsLHLRFSdNvx+5mduGCo3t6Hs=
X-Received: by 2002:a17:906:3e11:b0:c55:8af2:d1d5 with SMTP id
 a640c23a62f3a-c559647436fmr348550666b.39.1796918147961; Thu, 10 Dec 2026
 07:55:47 -0800 (PST)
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
 <20261209163830.476066-10-jthoughton@google.com> <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261210101100.143fade6@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 10:55:01 -0500
X-Gm-Features: Aa3M54q-4iNP2XkXZGRjHg7-dh8gFNsZnWTufnG39vMD4lLJPSxUc1Iz4nKsUCY
Message-ID: <CADrL8HXiSc-xi1Ni8vE-Ds+=zNtLM0LFy-125qgYW72rT+m_iA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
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

On Thu, Dec 10, 2026 at 5:11=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:29 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > uaccess_without_mm() is inlined into every user copy, including every
> > copy_{to,from}_user() call site on architectures that inline user copie=
s
> > (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> > adds either a __bug_table entry or an inline slowpath call.
> >
> > Keep the NULL current->mm check inline, but move the warning into a
> > single out-of-line, __cold function, uaccess_warn_without_mm().
> >
> > The trade-off is that only the first offending access in the system
> > warns, rather than the first one from each call site. The stack trace
> > still identifies the caller, and the access is refused either way.
>
> This also adds a function call to a code which might otherwise not
> contain one - so reducing the number of registers available.

Yeah good point. I don't think this is an issue. Maybe I spent a
little too long looking into this, but I wanted to be quite
comprehensive... :)

s390 is the only somewhat concerning case, but I think the text size
measurement I already did shows it isn't important. Let me explain.

For architectures that don't define INLINE_COPY_USER:
 - `copy_{to,from}_user()` already calls the out-of-line
`_copy_{to,from}_user()`. Perhaps this could be inlined with LTO, but
my tests with CONFIG_LTO_CLANG_THIN=3Dy revealed no inlining. (Results
below.)
 - `__copy_{to,from}_user{,_inatomic}()` on powerpc/riscv/alpha calls
out-of-line assembly (like the non-s390 INLINE_COPY_USER cases below).
 - `__copy_{to,from}_user{,_inatomic}()` on x86_64 is genuinely a leaf
function right now, so that case regresses, you're right. But there
aren't many callers, and I'm looking into removing these entirely as
well. (Perhaps this line of discussion will come up again in that
series.)

For most architectures that define INLINE_COPY_USER (arm, arm64,
loongarch, mips, sparc), notably excepting s390:
raw_copy_{to,from}_user() calls assembly defined in a different .S
translation unit. AFAIA, the compiler will never inline this, and no
forms of LTO that exist today will inline this.

For s390, raw_copy_{to,from}_user() is in fact inlined, so we could
genuinely be losing registers here.
Some .text size results for s390:
 - Without this series: 21,008,672 B
 - Without this patch: +46,195 B (+0.220%)
 - With this patch: +54,440 B (+0.259%), delta: +8,245 B (+0.039%)

+0.039% extra text doesn't strike me as concerning.

For completeness, here's the __bug_table size:
 - Without this series: 178,480 B
 - Without this patch: +19,152 B (+10.731%)
 - With this patch: +96 B (+0.054%)

And the x86_64 defconfig + KVM, CONFIG_LTO_CLANG_THIN results:

Non-LTO (LLVM=3D1):
 - call/jmp to _copy_from_user: 808
 - call/jmp to _copy_to_user: 660
 - call/jmp to uaccess_warn_without_mm: 54

CONFIG_LTO_CLANG_THIN=3Dy:
 - call/jmp to _copy_from_user: 808 (+0)
 - call/jmp to _copy_to_user: 663 (+3)
 - call/jmp to uaccess_warn_without_mm: 55 (+1)

Thanks for making me look into this!

James
