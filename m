Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230463;
	b=cJiHjLUYhF80B5XRsu2vBLcu/6UptYckj25NieOAUsURI/TnXMVd5qPB3AWaEz2hZRPe
	 T4vC+Rl2OvIeOEq+0zobcdDWdKK2+yRL+g/sKQV29mqiMMM5EoOl+wO5UwXo/hby69iTu
	 U3suhxyNsjZH0OSuRnbu9nhbSgmG8j/0dZsbCXNEw75Rv6HYEbIfuhPhCKOAXEYQcpj+m
	 OEnTY1r6+HazBNuv+q4kBNWJunvAlGhWvmvy01+KlyNuEOwBHuf2HLKosz4qZp4zh1ZGp
	 TTWBgAnbOk8ULXIJao3kGRXQ8tzUQcYQkvI4BHXp59EnODE2fjG23BNbVbrjjjUd1mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
	b=h0Q+xZmC7iPUOdW+/lgDaIAtqvd8lkfwqiNXvHITh+t3FZclXIymbbTDI0Y3WLpOF72R
	 t8/dWfPGFhsVf4YopWDh1294k6k9vuFGk0jwo/SjvxdbrkMr0CtYPM+5l5f5AvXmXOsZv
	 WK6TPMU9LZ0t6vgl2oheCkC4XHDYu1v6gLPPbFPDjDdTxCoQMq+PZY/aQKmYFUIkmOjWs
	 skxtK69KeHTs5CWlqpG6fNOVUNZZEw1RxJLELCW/LNFqBW3SqqjW8SHF1/LzVndwsM3P/
	 0FIzGLK66iXgzjYFEDPAflUhlmCDe3h1B22MEEQV2AATtQRv45iWlv4Rl9U/JjkZN8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D37606A333
	for <io-uring@vger.kernel.org>; Wed,  2 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D37606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5127c7abd5so2036404566b.3
        for <io-uring@vger.kernel.org>; Wed, 02 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=A5moTjbXDVZBeDz9aSxkQuOdgEJkD1D2tKNGx5DLKuVjUc4rtcLwQUOCREhzu1j33v
         6oLoaB87/l+7aQ2e8OQmtgFE9jGBF6PiHlGACswV7o0vcF049xSed358ag14bLIo7PCl
         3WBCF99XfoyuqQTSCw1ZJ+hMKqrmhhVJbGLhH/BrkuNAE1u9EUj82Fcg8kCKrKefFs/d
         9BjnHCo/YKG7VQ/6SHyOMZWxqb0xET/cETZ0QhBGmEaZSyj0rtz1jtl9jphfAqei3Emm
         68SnQ3eVhjbkwKoVE81odR/0TstFLJqo0Tm4BsrOIdbN+I22l1TMIVqqrM7+f9t3tLrV
         u6Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=aLRZSnBa42f8vCyKsdYRHs0R7bQL//tvHpV7hpqlB/c=;
        b=bu6csnCqsuOzKjNJ9MUevRiUoAePHAnx9KAHnHYBo5qHj6oe9PBK7F6Ez2/b7R4FuU
         bT7RwXVpSJ+M8buj6npMh/0miylBhiV00nvYdq0R3XV8D1hKU53FOGd+nGCU/BqQLAn6
         2C26bqiLn+r/B1i9Z7toVsHTxLmfl2xT45mvm0z/u5mTn5oloruxt1LJCyjKrUBDOS2y
         Tpq9Uxb+MVLozl2cZg17AXkYYAspB6R7avmU6ENaLHTGpjJ4UG9MIkKtW8ojhjbV1dcZ
         FMGCjC0BZZLvR9fjp5z89sctvvZryDEbgotRwLbiwLTDumrS060SKjTlMYHvoQvjyHtc
         6S3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=Fh9PnY1agGqTe7MCnQ2gLpY2lsXyBlmDbX8iZ5xiWhzD2YxpHQ+Gr1TWCjI18zUgcL
         ZiqhGqJn3U80lDl4S/3oz+3b1BvN3CoXGUlxYBG3qqSyhCC2l2biI5TuGCel5Dkcg+v2
         q6NKzFT9CzU3T7ytD64nKJh1HBY5d9tieb7Chn7uZDkItO2DByc5gDnrW5KkoQtVPTj4
         sc1kpk/0Hurn16cGjebmp1PpbIYuqZaYK2vJ7Lbedaaqk6ye8ToOAn2jlpRmuTigyQIE
         5UZcp5HXmmVNhmacMBHOE41BpEZCsLETFBexx28FmOgFmA45+jw7SU7RuTHO2T+TL1vx
         cllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=My7YPkCteSUlH+VITHdkDll887ot79TmiO/BEmMqtv4++mKp4tWuokBG2hdk70wYSg
         glcyuVgSw7aZHj1ppHaCw0DzRMSPTOyNGbC8kcz6gBAhn9VddHI6A97jDGp7fPWnAp20
         sWAtaxLi4GHoPKU3OVRXeSpxIa47afS9ZoIJt//l4lf8pQSZGo85FcRz93nj5zG10txK
         2uTyDYdD4KjDSzQeQt/MxehLZbP+4a0Y0JVyDR9kRr7sH59kHF3D3b8F6LK7g+nXbHxB
         tv85lGwpIhooG2uWFVZ1ROIJGJeGMq/pd6yvcNMBmMchGIRJHm5UrsqsmdWtEjn/xZds
         MaMA==
X-Forwarded-Encrypted: i=1; AL+hErGmq8XxA9AhAe6mUfKsoQ3f171MDLqvSH5Wq6+xs9oNb6Ito/vd14Ae0WluTpzv+Q53oNhtEiawmA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9N5Lq/Y+7KKrZjFZLxho5uxGV4UP9TvA6T7KSufAOEzweRpCkn
	qmvzyWD3bxThDrzgo2BhjJ4LvP8ZFK6q1sHHYo7PQYXzGlhpYpvVSmKq0SQviwy7q+1M3r0dPO9
	Vhr+bBfCYcgIQc4bU8EGvh1eoHh/5EA54yvy16/Hs
X-Gm-Gg: AZFdTZcMde4XnaCe2lmRMsjGYgk9sMswPPKIZqtNrMONbzyGVkvhJmY4lyOYilrR6QU
	9bKDCYiNKOAcxFfYlEjJPAfIa+qAApk8pJ94PbUxQdeuEEpZ+yG7CeOJM5TjY34MpeYLEkMBchP
	Ghkm5F7DGaEyit8QxszG3SMkcDxBgFcKUyClEPAQmRbrPuUFblVMx0Uyx3vwL2apZcMUWS50/u7
	SqEilb4q+2Tqdyxh1uhFyh2K8vLyOEs7Ww925El8P9Z0/XmsEG0D79SpFbtthqUhTd4R7R25cf5
	2KQ0EBWaiq1of58br1RVuvtR+XO2tkAHklxT5ngI/qvjW61UhVANrYtGTQW3pj+Sr+b6pDHb7Zl
	aTwMnwJqyMXP7PnqaEiFfOW4Xe+WvYS3G8autP+DRGhA7YElq2t3OEa6ACldBJ2SOCgCWtlChGp
	LmUVgPgfmQgHQeo1XKgVthBKR9KSeqQxVnNj+LVm8BhG7WWKUwG8Lhwf3KXmVkka92mEkvYQfLD
	ER9mkBL
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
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
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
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
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  2 Dec 2026 02:39:18 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > With masked user access (x86-64 and powerpc), mask_user_address() and
> > masked_user_*_access_begin() take the place of access_ok(), so the
> > NULL current->mm check that the previous patch added to access_ok()
> > doesn't cover these paths.
>
> Ugg...
> This adds a conditional branch to hot code paths that are pretty much
> carefully arranged to not contain one.
>
> The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> than others).
> (The same is true for the previous patch.)
>
> Adding tests to the unusual call paths is one thing, but not to the
> normal paths which always run in the context of a system call for a
> normal user process.

Thanks David, yeah I think I'll put the checks back into the copying
routines and leave them out of access_ok() and the masking routines.
Christophe and Dave had similar concerns[1].

The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
measured it[2]. Let me know if those results concern you.

Thanks for the feedback!

[1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.=
com/
[2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4=
-AcysFkw@mail.gmail.com/
