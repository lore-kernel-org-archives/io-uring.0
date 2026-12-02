Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229096;
	b=w1bT7bMXx60YUyoetKlmXiDU5tftMmX/84tBujIU7JHZzHTa5MTEJ89HF5S3nQBdt4SN
	 nfcHR83pJTi0v/XEXYCmC6rylRuRGMUoJsX80fpNHxl682leqRpEbTIMg9ez/FqFg5IOa
	 7xVy7dV5GTydmsBW9CskHJiEA2v2Fmjz+o+6KXRb9hLvwNcnxzdGSnpXIb1Z6ucb/0yKR
	 ZIpCflQuwPotWq+0ys56lyxcD09L6aBCO8Q2jQq1EG6L/HD23Ftlvs/QsDVue5wjkSJhf
	 04Ol8dOCfQuWoPfYE9+6ZWGCBBOA8CuYHa/GmdakxRB5qN3w5oSGihs8F1FiJzQG/lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
	b=E8ee0Cs0MDqAEAkJPVOwaxwuq9OaZ17+SYdo95mLZ+JIAnd8HCjD09+4kGTum7YTlPDF
	 qidGUlVi3Urzf1S2FbxASfDJhfdCX2GwKRbIeCP5RdTTazmEhN0SIJpbFZP9FGyTg780Z
	 ESADH6+trS05utt2PIcmAEgD3oqBa4CHY6hzJdzz+HWYkcMzrb1G3TNYC/IrkuoJixNmd
	 SxuebQKsLOxmGePdhhxsrbAGL5kYWkx9MX65juvXm10ZPZ4ebMIBK3CZTv/BchrONlLJz
	 0nPQcb8BVeYm6phSPubrgsekwZPE1SCcK9fM5Tdf0JJZ3BaHL8Anzg4WVl9rPUSCutw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D0B606A32D
	for <io-uring@vger.kernel.org>; Wed,  2 Dec 2026 16:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D0B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1796985366b.2
        for <io-uring@vger.kernel.org>; Wed, 02 Dec 2026 08:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=eOMn84ABZqtVXH6eOtJXC9ULaLPyPbFSzvPqbOWmuboYa7WobwUup+WL+Z5KJch/27
         btTJ6f9sgvvYYaLuIIi6In8ZwS8bZtGC5dHeT9Y6R+1c8lx8sdKewcRfe+etjtHjYP+I
         ly9UaKPilSXijUiiHxtMG97Dl7V+BHvAEpU7X+clgXY330UHhmc//Zulu35IQHbqEQwH
         sH4i5x0c5fOPUTcNHF6M8tmvRteNpIlpAUII31zTWQ3XJCn+JM13kbHr4iM1yk3TLW95
         v4lS8CJhfVokGdFFCRtf1MjGgzP0VHhStWThCEf0HdLhODblz2sH9ytBh6L+WAz12Ngx
         NYZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=hY8zYljQ1nkeMICJf4Fr37M/nL4drtc2Dn6g3VvSA8I=;
        b=TflrK5jiTeYUGki4E7GmAVGz632cIdS8uLHa9W2VqzPfB8GE63iVAWAa9OM/UzZf1n
         ozGkBDp1TVlk9diRd2Txmx8xdUE/ulvz8YM6IabF6Wt1W5ZEQ7yFnMAQVDt/Z8MfztLQ
         53DmajsusiyMFEIiqB8tw/reUxVLFPOMbBpkbPHQ+BewfWxH2vNS49HuPyiOCRam3r0U
         lLnM+1f5l2uKc91eLBBAp6FSwGuwhL3Ph8RJQUZEjCJ8TfRGvYxkVuj8nsG35OiEqxpq
         3ICF3seRw4FFITXigJ2jGtt4XvchPgEL1ZiUCMQu7pnva52jLXvF+jh37qgwqoBc3gzo
         SOGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=lYb7vWw5K+us0RpAfin6vDglY5oMTp5H6+xkhFh60bUZAePxeeAvZoR6jVLT11hAwn
         funNd8FxtVkrP5arMdQ5ZZxrTBGit42JuXyyrKqZRtruKKDGnvNQTne4GNzn46gSLnQG
         S68JV6Vxvm/bZV3+ZPbqTe4o+axDSiiy4yb14ztAoJG0N7eBwDyTshxoXJZamhWz82xM
         k9XhnSKBIkGEyu61UliCKgmL20+5FZP+gU11UOSUO+g5SIotlYUDf2FcGhJv4xfxSWEL
         8B30Tqt+YnpzgXo4yc3hqjgSLkmZ1mK4ov0lHI6ZNNyAMsJ9qogDJAuGI9CAEPTTC3xU
         prMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=un460y95+gSAS/RnqKRl5e1+r4pcwdSq2SddHDiOxhRGv8YS9ZzdHHRs0UU74quy8B
         M5RLmBFbVjD9VJSwWNV/mua7+jd6KFmX2sDgl4U46WhDXIV0rqm1/MLduk/qZz24Vx2j
         8d/B8O6fvCrLpRNc6eRsAbarCF4FRNp6JFNWuLe11Z145ZNWCz0eCMeAEZfxDQsbxY05
         UgICU0zA5xLDxQGdTMG+H7DJOfhv7MWdZ264AYtswRJAuOG+It+uyz4on3foHOTbioXq
         iEdHURSoFPd00PZR3cIvZJH0QwGgzMJJuhN1QOpC2s0bbSMLf3y011at+Cy+CZTgdwfP
         YGDg==
X-Forwarded-Encrypted: i=1; AL+hErFuMyeHNRl0gd4dlOCg4OVqj6/G6qvSF5wnrGsHVjuqE45jhBXmyzOsMJAj39ZeNKzYP1aQeY6JcQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z89S2IaQSgtyb9u9b4/W+ZnY/YvcGIAB9rsi+LlktWX/0n/q9W+
	J63yh8lumQyWfJpE8KFHuydSlzfVG2NXLyd1aQa0TMPjkY2fSgyLYp0meQQk4waK22GIhVHEkG/
	2CTO4ee+Idf/vmCVFoTZM+Vszu0o1LwTKaWTfjPwu
X-Gm-Gg: AZFdTZdXwwNf2CtlweroGzZWX1p5cZFClFMIBL/8DGBZlslAC+8XrumXPMevlEj2FDt
	IbCyYvb7req11jE3tg2zM6Y89mAXkuO1v4Fg8vepgqXYaGkj3RynsLOUyudJA+i/7ZtO8V0iRXM
	Z2af6g87I9zUWEOLuvt8OE3edJQpxZWeQ2TIu83crT73H34BgwegrBwh+u+gGquzfmtvoAFDVxO
	XLLTjjHJy3hCzY1hDK1ONJfNhpycevwxyfpy1Lek8mE34cDDHHGEJR1wvFuQy8NeQVsynXsbXWy
	pbHWAtLAfwPZQ0xbL501e1WvPpEsoZzOtoY746FekCveZGkN41aIy+rHQukNODWSPX5GEMvUcd0
	6b4Fq8ZFifg6MSkp6waQ4YlLVoBVj8KHa8y58FtUxy8Zc2tgp4D5at+mdA8TIeS03ykVRymrW5A
	iJRKtioJGsNBnJfgB41Hs+Noshn624flCvEyCoO3Aj9WfFv9Yq6cgzqW1gmAscV50+H4JlQA9I3
	QH01VZRdhpedVmmLggKSOoWT3+Qyg==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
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
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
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

On Wed, Dec 2, 2026 at 11:10=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit :
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather tha=
n
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >
>
> Instead, shouldn't we try to get rid of this unchecked user accesses
> completely ? Linus started already to try and get rid of __get_user()
> and __put_user() completely. Shouldn't we continue in that direction ?

Yes! I am working on this (Arnd suggested it too[1]). From the cover letter=
:

 - Patch 12 adds the check to the unchecked accessors,
   __copy_{from,to}_user() and __copy_{from,to}_user_inatomic(), which
   rely on an access_ok() done beforehand, possibly from a different
   context. This is the path KVM's guest memory accessors took. I'm
   preparing a separate series that removes these accessors, as Arnd
   suggested, after which these checks can go away. I've uploaded a
   draft here[3].

  [3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

The series itself is quite long and touches callers all over the
kernel. I'd prefer to tackle it after this series. :)

[1] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.f=
astmail.com/
