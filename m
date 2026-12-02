Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184427;
	b=lLZWD9IZzlPh8/VMbrpq2/CLFAfPUZugO1KMsxzt0nd1VssmZe00Vs1gcFRmmfwXBlPc
	 ALqVXWX+1SvM7wLryB75QCQR/MWI/O2laHu3yMnaxTcc9tn9+5nOzuOpGoQrSmMVwN8Ai
	 reEvqj2jipr4f4NgZEJf/9UbORoMV1v+ba4plpl3hhCv36ApilNkfMzP0HHQYUH95ylmW
	 odxvjvchfei5Rg1rUyvGFDFiv8qgiOcGi3GI/s7w7odiVpZaih0PfmKDZQoDKPMbCge3m
	 tn5JGjUJYv4NLE7c7s3ELMBC707fCmXX98U9Lr0xHbxUf3LcBdAbkQkn2RUGCYXNd+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
	b=qjJefC4hC+gaS+sm4FL/FJkUwXPgU8H1lSMaBPJxPEF97xDNV9RWu05D57jRs8TDTml5
	 IAuIKz45cwJ41Rh+/XCRsWRRens6brt+pO+ULlz2hfUzV3ELe5vFQgO4EPVV0IyzligLu
	 ERkLfEjA7DRbwK/+xor96qF1SMwdnvT1vzQvIZmpBBohqYNZFkeaTGtLmX9dpdkDGmNs0
	 PYiNkwRumalVzZS4wrWO/fh1nSiRWwumwqojkL24T+D4BzwhczawQ0RS42CR5MR3ax3dV
	 KQ67iVL/rtcSWn4d0a7kYQsp+CCz7QF3jSRPH+09auW1pGxn7kFrljnqhh92vcuy1sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0772E606A323
	for <io-uring@vger.kernel.org>; Wed,  2 Dec 2026 04:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0772E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2378759b3a.3
        for <io-uring@vger.kernel.org>; Tue, 01 Dec 2026 20:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184426; x=1796789226; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=XHjqw7LS97Jf6ow0mBEQacQDjPFfNoOCJ1DEpKaIWdZbjptrkLaKjWCTLMQRA6Jiqs
         GvhGHMRibNLz1l0tN7yeme5B8HFYdRuK+jl2EbPwbrz/9ighFcY6vD3UJJbsrBpFy5Xj
         JYGb99XVJs5sWaN9K/4NLt7RPuZlvBRyo+6jrJ6NzWDnxCdqx1DG9hAeASSv1Aay/KRa
         mIxOkOb/fOjTSDgn05YvOJoyN7aaNAyBTysiP66wOY1biU/D2c8lPSMygyxYmKQzWDEK
         kFrwoTILFkjwzLVCdNaDLPKOyyQjBh7JC0HjxQHHb3qwz/eO/ZWm1rD5Li7BlrS4z6pE
         ngtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184426; x=1796789226;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=bQIv0ew0UNsU6YNG+m+5TzdQ250Uat6n4u7UWA/Su0dsSkcawiz/3CNsL9vqBw00bP
         E9CQXqcudEJqC7O05cTo+jws8JcRSZDaVKxyR5BELUHh7NuakRlEoGsqIkB746fA7Sjj
         PGiogg2vMK9yokhkBeK/KFpfdk+m8gQMNg8rtzZmOngMpN3j2w3rqcG9vm/5NSZBSWtm
         vVer964vApyWzUB+cZuS1JGZ2udp7Bxcr47RkWAgh2JCBK+NJul/j7914smI2dIH+wHJ
         4YMjnGaiZANz84MOMx5hJdK28+LKPUoRxBhzU3szqdzseuU4ZchOfdhsQWG17QcunTmv
         CFig==
X-Forwarded-Encrypted: i=1; AL+hErGoIyJg1nwHuABq9IdVVB6JR4LcSQmXhNvoggF5znuSVWsVWEz0DyuczMnBj4+J3G9f6BWWmJDMTQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+3Fcm3E1bGGwnyRjF8YvzheuMNdLffN8IcP5eBZ5ZK4QtkdaDQ
	84oW8TgerlCKqlgBrGSbYYb9Poo/h4V/5LjHKbs8Dv7XLSMfPjmBvn04
X-Gm-Gg: AZFdTZd0+646ybfgksJ+7mHHz7Bx0qeMG4/Oi/tAAPLFbWdi5mQJtYxjaqJM3ys8LFr
	XpUyvheWAYs4amk650CJ3OfU6y/Zs4opya+PTUUQFQ6ozhzCzL0VO+5N/XuTeXGS+pFRH5kSsy4
	9yg+AKgUDCwhdggDzSdg2K88K2rmmsni5paAfOyiUKGETqe2QVbKl/RJmgSV8DZFdHGOhYDmna8
	eonm1WOlvgbGrmEfIoyARr5ivja1hnbrcoiuBTEE+fsSlMNDb6CO5QqKvt4sdQEbZJn1TQagsk3
	RP4/8t7nDBDlcayZijSno7abMjaVwhYX2XiwBfjpQq+FwBV5tACt61fY7XdEQ7hE7Ki6CQuhSkT
	6KN/I4/zxNyv+yqIdVk+swmeg+XrHoaVG7hL/E6mJCaNRA5jMTaLMjV4k1KJXHK3uWr9Pz4U06u
	cp5KASOCmuZHBn8T2eKDtTlBUNxgwl/wtD2c+NnV2KT+Lc9/DrtnfeSGg/fDiBM+RBKZnnR9VV+
	DBAE9j546UMVNLj5NbVF9nPscPR/C+gvaFc5dnTIul+gHYv9a2M9Zs8DBl3sYFi5+jKnQ/nMcm+
	DxTDA8aFL0CjVAhXgMTSAeNNieBtlYYoDVIwov47S00P/ZEZEImrA4iOqIsoFFp3WNiUL6/TA33
	q6QmS34Kjs9XnKkbJYJkt535UrSW3qONj5xYy8qEyXrejWlhosahcbks=
X-Received: by 2002:a05:6a00:10c4:b0:886:3bd6:fe65 with SMTP id d2e1a72fcca58-8c87b9d0526mr41994300b3a.19.1796184426014;
        Tue, 01 Dec 2026 20:07:06 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm20735054b3a.14.2026.12.01.20.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:07:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:07:04 +0000
Message-Id: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>, "Jens Axboe"
 <axboe@kernel.dk>, "David Hildenbrand" <david@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Chris Zankel"
 <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh Nguyen"
 <dinguyen@kernel.org>, "Simon Schuster"
 <schuster.simon@siemens-energy.com>, "David Sterba" <dsterba@suse.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "KP Singh" <kpsingh@kernel.org>,
 "Matt Bobrowski" <matt@bobrowski.net>, "Peter Zijlstra"
 <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-mm@kvack.org>, <linux-arch@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <io-uring@vger.kernel.org>
In-Reply-To: <20261202023920.595207-7-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com> <20261202023920.595207-7-jthoughton@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
> +	/*
> +	 * Tracing programs may run in any context, including kernel threads
> +	 * and exiting tasks, which have no user memory to read. That's not a
> +	 * kernel bug, so fail before the user copy helpers warn about it.
> +	 */
> +	if (unlikely(!current->mm))
> +		ret = -EFAULT;
> +	else
> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);

The nofault helpers exist for callers that run in any context.
v1 had the check inside the helpers. That was the right place.
Nack to v2.

pw-bot: cr
