Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997192;
	b=kqcQ3VvNSO/90ILTWQ268itauL6a7wgbBUczaONbeDZ7HTgXVsQVvjqvKvQJUteh9KjD
	 vJ2/o2wHycbXCKQRcZ211dQ87lWiUXoHd945QkzJvSj0HguZJQmac4hNrr8XnaTMvn0tx
	 8rjF80ZYAc0u9TH3y8yVLqW9Drr/d1i38c/2/QowavystCAZ/YOMBp4xXj/CKUIul67Mj
	 Gcl5Y8OIsq2uTiGVIggNKHd628IFOZMM+H242h/wGoI/Qq6hQFluY9zrUx435Gbt5Q7lz
	 ZF8fxNp0144bpx6k3aSKYHTXcWv9QcqFCZ/99p3uGUi21OTiok/3P6/0r8+i8VC3JBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=OjX9h3Zkq3vtquWRS4ps2T3CfRfgkNolMb47cxYb7u4=;
	b=sEDx97igDyBAYzqvCjwwo6NeWxCjXmsMXy1oM+PJa0mR2E2Um0dpL1CoL1Ts9cap9TYo
	 oVmW6ZSuFGuapE6H2QfeYBatYfTf2bU6tY1YFrKa9KxfryjR1p52gwPhyqXAjcpdQLpif
	 xNfjqEha2A4SxAzIe2mLRNmdcZAmB2+XFv2uqTXdnkWDlNiXcPyYACWIREGxl6V8TqWH9
	 C0XNmNmHjZABhkA9Ky4pYr8HsHuKkA3ODcbA74nxGvWaDbKr82jwAmnPZA69b1YWP2wr5
	 7WNf6G1hXVDBCh7h2mnOIgr2vDg5Czqn67d+F4A10Aavg4SaVHlYhA53AHg7VdChMwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FmkyGZYu;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BB5606A334
	for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 03:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56BB5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FmkyGZYu
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2011601c88.1
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 19:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797997191; x=1798601991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OjX9h3Zkq3vtquWRS4ps2T3CfRfgkNolMb47cxYb7u4=;
        b=FmkyGZYuGtwmcUzo+J11h53mBbKoAFpx43vE9Q/wIAHRpI5XW+TYGxkdM1Cu7ztmEK
         Zco6qFq+adBe08l1Se0qp6Q+ZTEclMczPZZQWDbHQpX2lfOiYQUPinnRvACwx6j7sDHQ
         NfRMg/6hAdbZ8D2qrVJ1+lzPYUjvnp0HSusWbxfmw3aEvmDTH9aQ2Lxo6kRiWgp3vVw+
         2yqvnEnsoj5n9CBPNWSX2s/SN3hWi6vMcKxgmS98K0f8hZwur1OG1Pc1uhkh4qA5f35h
         fn0Uf4tR+aajpeNY7MaRWW5eysjLIV7yWgSoSgJrZSjQBh9uSXqaU0YYFgucAV3yKzlg
         3D2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997191; x=1798601991;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OjX9h3Zkq3vtquWRS4ps2T3CfRfgkNolMb47cxYb7u4=;
        b=qU99HlXY1gMk+gBJd8Ud4dQzgO269UCiWt0HMtzUGYr+aURW5QizQ3Cn5ptHPO1af5
         AVJ9Yc6AdcepXBAEi8+B9MV6sANx5rFGvkgQzzmJdWl0/vctg8V8O7cj5fmFKewiVXGh
         unrNVg+uN6sEcdJZyGeRTLJiHs6hRj8GLQY0kZm77PPHSMJGLEX/P9InDp157+6ifkN8
         7w14jlFpgXzHPjVz+mUsHNCR9W/g8uqbMpbLq5yNkXE7cKOi3y6c9bxyzKPZ0B3RLnh5
         lOFB8XsdRT2OPMoYcu6B262Ad5a7+djmzJRocyqafS+UC6TOjkfzGg0nGAsKpLo50tKN
         chmQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ8ca0dJAPEjMrqPA073oDCn3v8yOdyPrdJDwmAimPRAGLB2eqZackJNMNwXq5APeVoikBWoMhTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE89NveibWlFk88WnZK0nZW/v5+dTlCBbnZRJCboIT0p0EeOib7
	/ItneWEKp2LvylHI9lK6RH0fPYH0i6pLaOgvfIBSzmuQnKj++n4Bvjw+MCmR+j8tc/4=
X-Gm-Gg: AZFdTZettBx7u8Sx1Dy9T3PQJPsgN6sb6deftRTSbsV/ihRsY1KdU001ZCHDBPUai52
	F+0dRH2KkdHPW8Y+x8ODSR3o5OVYf7tBKWKJMbeIKO7gNyhwDP+IM4xaObp5DRMW7CtOVWlsuEM
	pWlJPnYQD46T50Lh0r1dsWkYSKvMs65vQEtpD3lrYXUXbDVninVZMBfnPWpU4vbWcNBiQDjYWOR
	IWdfl397MGFSRC6iXiaqA5hVtqHkptZHTgAWgYhtgf6zwPRM2ZNTiivPKldzmwlurfi4hVfMDoL
	7yTFvv5kqFeqOwE33APJ3ZVrkKEnGtvfCkhjSo09yNwKETowPlqcE1iJ8+WsNxbf7jnzRQMzHiE
	NeX3tP/iWMOLYhbEHhfY5pPa12cVx54wolc4JYgSYFY6yTZeF3ambneLNikcFSJkYzdVyH6zILm
	vFH7uS8Uf93V8df2bSku4WtYzWhC/fW2TXeLFeMCGvQzk3+I3Ujeh/jRqpvZJ0J8SSQ6zrv42oN
	eUPPVNUeG0pHW1BmS9vA1YBK8HiN8g0TZc50UA15zQNE1xNigZKls2T9/h9Wnxrys/DtP3CMmi6
	5B2jgOd4vHygF5IIK3kLGp0cl/tjGBgEv7CFRQAdYipj50iouJ/fO3oPMBd2SnKdHe3bNugqUnk
	96IT7K2wkdi4ufBOUlY5DjNJPjrpymlwY0LjZQMXvKewXn6UnUQ8t3ER2q10l1EzXlq6jLEM2
X-Received: by 2002:a05:701a:cb8b:20b0:1c8:2aa:425 with SMTP id a92af1059eb24-1c9b8e1439dmr3859762c88.12.1797997191468;
        Tue, 22 Dec 2026 19:39:51 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm37831921c88.7.2026.12.22.19.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:39:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Yun Wang <arsenova@a7snv.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 John Fastabend <john.fastabend@gmail.com>, io-uring@vger.kernel.org, 
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261219034738.2729132-1-arsenova@a7snv.com>
References: <20261219034738.2729132-1-arsenova@a7snv.com>
Subject: Re: [PATCH 0/3] io_uring: fix bpf_link release deadlock and loop
 task_work wait
Message-Id: <179799719037.13110.1515211093001580428.b4-ty@b4>
Date: Tue, 22 Dec 2026 20:39:50 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sat, 19 Dec 2026 03:47:48 +0000, Yun Wang wrote:
> Since commit aa001b5a2660 ("io_uring: put request files before posting
> the completions"), __io_submit_flush_completions() drops request files
> with __fput_sync() while holding ctx->uring_lock. io_uring files are
> still deferred, because releasing a ring takes its uring_lock.
> 
> A BPF_LINK_TYPE_STRUCT_OPS link attached to a ring has the same
> problem: bpf_link_release() runs bpf_io_unreg() synchronously, and that
> takes io_bpf_ctrl_mutex and then uring_lock. Dropping the last
> reference to such a link under ctx->uring_lock self-deadlocks inside
> io_run_loop(), and across two rings it is an AB-BA lock inversion.
> (patches 2 and 3)
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/3] io_uring/loop: check task_work_pending() before sleeping in io_loop_wait()
      commit: 70cd010f372233edf428b085b96a17b889ca88f0

Best regards,
-- 
Jens Axboe



