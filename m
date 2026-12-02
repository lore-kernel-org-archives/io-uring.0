Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229679;
	b=QwWIJIf00KBN9p8JwChcXt7tkOqgLtEuojR+/YThlNJq32SfGtmwxMu3Wh1mg5dV5TeX
	 3v3nI4kk6o3H1VLy/nOkVk6NwbIQ4uIeiEI9KgCMeoSO5wSTgUtFDPE/zkAn7U4O7g3hh
	 MH0QoyfgD6MJ+7aYndPoTLzJZcGFp0tCyzSPqeJiR48LvgqlwB6lg9HpF3QmYzUJA2ceG
	 5dKi6f4JnUHWjNdqaC/f9lSOIGwE+yAif4/aykWtXxnDlUE5akBubba52jPUQGZW4h22t
	 Xs62NDvhfhVVZylPtXVAZW32s61XWypRzFuoNwenbLSwTTFY2nGX0Y8sT2qn9ffaNWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
	b=33bhFZK3UalQtMOEGZJkaHnZukvcaBrtddNQFwJD3nT+4ZR4FoStvyMSqRJOAatK8G5N
	 pf/dPbcdzDNexoire+ZX/v+/S1KycUq/3o+Lmyvs/wMdj2liZwqXbnUCAuI+u5xQkHXeS
	 67xMETmTrGhiGrH/4VmQPYL8LJObEUrKl1O2za4LokKvMMM7oeJN0uNwQu5OhmyCeP+LE
	 CzM4FqitPgSKweCwuDLZwTZCOTHPn7GVL0qi92UQYbY7/8s5yl/7wvUudnS4mz1LW0fWS
	 Fy49Fx9YsKVUS8MhyBFP08e+DWEiKKHpn9kG63UHyO90tvwcn1XV9b5xYriL+BYSPsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3A9606A330
	for <io-uring@vger.kernel.org>; Wed,  2 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C3A9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c51d158acc6so910865566b.0
        for <io-uring@vger.kernel.org>; Wed, 02 Dec 2026 08:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=XzWrC1gDWXuoF4xUg31rPDECNkzj5cNpNGNM48q1/ZWZ4VV4QLVs+Z+fQ87XjKNYFU
         Kb2X9AlQsT/w2QjS4TI9gYMpR7bHCYbJm2xBiQfscaNGaGCi7I+yMJz/8SrO6RAJzk2B
         XDWZj4UnjjrdD5zuvQha6ZYvb2pCft6WfdNA1IW7YrEl5jrN/gS+UKYgTgsAYkKqzUvd
         Ygo9lKaR9d87XdR6lJbS2at3cB84Pmp0BRPdImeUte2UwXEHhGe+YjIk3hTqz20iVl41
         N6/QhXbZMTFcATXxCE9+sMp2569AwAFy0ZMUYVG5Q5Z+d1m9aJ65MmtbDTBHF/ceDNQa
         81Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=whu8PCXUbHb+ZZDN3YPdUP0JOYtTF4CFqBjrjdjhptI=;
        b=JaELYAkeV0TZDz2Mwi9YSggfNfqpKhsO0iDRgBpmnzCxKEaiiuohouNXmyWmBeHrRq
         ut1cai02gbFQnyxai5sVsSPR3ZMDyGMnzgW5mGPV9bAmQ9ZzS90Q5ZA3OT2xl1OBLk0Q
         pgftMyRtKp2t/PY/ttsdwNlrOrtCX55gfI6aFYJeld+sJUpRrVsrWNcAJpscOFn3EfQV
         2XASsvoD8Qoq8LI449eXK4Mhb00dKJI+zMrtSLvNtwP+k2ZEChotSabzwvSHYhG5ErZB
         eGaojaPQtELttsAZs22X+btJNmI7Ud6GkzAn6OwTry8La8/THvc6r5/EaQ1WJXVAHxGj
         umvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=YLHuVWcLJQy82n3iq3b7BjtKd8jgtGm65AJL+30twWNAP4WkoU2GHwUMnaoattCgzH
         Fys9xuqvzOcvFsRmRGVoA0F8N4UgBWe/adDD5q2lyxTJFNWLCDYuqAMnjsX6Q8+UdXDu
         ulLIb977cMFjNJdwnK/yUiZHtvl4Ox00UzJ9dCPg0iSXzqtRVqovOm3b7tbV7D98Blk9
         66M/wy2nBJ3y0sfTq04LYmCNI+YbfvAZfZxQqoF6O5MsGm/JLpmPniClL5VoJadXi07m
         eTPYYpHVPedBVtYWreyNJXuSVLL+1bDQGXbk4Ri7UgGXnWHyVhIVac1MSgtZwSYE4pGE
         wbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=mQCxR4PwARXYZ40gM5v+feVRCXPOYPFE979P11QohWufr1CRyPXKkwsNwxUaX6fs/N
         d0uNJnus/FxpdphTguU57P4GR86WBGAoCUrXN1BhwpX924/6QroBQuF5jdtXRDnQcywN
         Vrvu7lxiAr+a3ziL8ozcO2WYtHfjmNOo3t6Y11bHAys7g8+eg8q6uLbijRZyJAvp+5pa
         qwVm3B/rz1LCNG4LyaC+8tZaL2SxDxxpTK3wcuV4OAN/65g0P0a7xsPDoKF8YBarudRc
         qMKosQKtfWGgtMJIsUp2y1VDmh7DSSP0VUwVbkHrvpYfgcxzECQwuhj+8ZYh/BXZizpu
         oHNQ==
X-Forwarded-Encrypted: i=1; AL+hErEYbTNRBN86J7x/DRcWZuuaKZhPj9ByBiDl/3MPNURROP60khCN7SFF1+2gZi+svH623phQ0nTmYg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/oBvu468eBbJFZMJN/PEFsW/ohxQz5KFme8J2I7rkwRWcUGHrf
	3IsIjirr3MgF0P6060sL0vMofCt1Df6dCdz78CnRL1nFtSmv0dTjlZlTmtOZlBy3UgGSDQEczU7
	pR8ElFAkMFl7coJ5UNXUtbNv/5Wd4O7sbOprv+cQi
X-Gm-Gg: AZFdTZcKrq3FcW4uL5oPWnHKfLvDLSLLs50zSQWVi3pmW5sfkZsJd+g4EV00rUweLwt
	XPlhAOfNcPgPf2wQOViHhOj4eQpPaIw8Wcq1FT3Y67kmifSBDVoU7euTOFeVUYn1Bzgr+AVxg/T
	WHvahi4b0dw07WxgqKNN2kKOkvDQsDwBGZ/x8ms+sO/hKDLlX413h/tyIcLC31mouxlgaUk6nec
	KDKHALbW4k5RkRinjy1D6nkvOI9WJNya9oP3SN0UGROFPA2I9/qFkyhFA2AuMdq4jOw7a4DnyX/
	ZnwGoCAusnOfdkhWWL2VJSqcUrIhjFREFMN+IuJxgLkQLh56zSREF1uSM9OmCzPNqmY9VAIUyQ7
	k1xaBCwnDZpoRIfZXW9ZpbRi47d0XNXkg6ZORM0eUUnqA+FeOWyhVl0zyu1UVzwbxPqJJWU/wx+
	Fqadf8of68IkrJYEX/8FwYo1X47Lr6JA9Vp3JuAlV7s5jkeQFkBR2uvDQVkIUg1+Kj6FSrCvp2M
	m5JCXL4
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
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
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:02=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> > On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com>=
 wrote:
> >> +    /*
> >> +     * Tracing programs may run in any context, including kernel thre=
ads
> >> +     * and exiting tasks, which have no user memory to read. That's n=
ot a
> >> +     * kernel bug, so fail before the user copy helpers warn about it=
.
> >> +     */
> >> +    if (unlikely(!current->mm))
> >> +            ret =3D -EFAULT;
> >> +    else
> >> +            ret =3D copy_from_user_nofault(dst, unsafe_ptr, size);
> >
> > The nofault helpers exist for callers that run in any context.
> > v1 had the check inside the helpers. That was the right place.
> > Nack to v2.
>
> Looking through it all again, I agree with this now, as it simplifies
> the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
> silently fail on !current->mm, a couple of patches in this series
> are no longer needed, and James has checked the remaining users
> for correctness.

Thanks Alexei, Arnd. I'm happy to go back to how v1 did it (so we can
drop patches 6-8). Here's a WIP of v3 if you want to take a look [1].

[1] https://github.com/48ca/linux uaccess-v3-wip
