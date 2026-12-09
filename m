Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786099;
	b=IknCm6nwgZwvZqmEu69mHXftL7sbgDgSJeX3at/Kbs+Hw8erCmdaHyCIG8Y4fPLh/P5C
	 HTulTvUEGDdnSTeP7ZZtlGUFxsrLEdsODJEjQde8Vn3gG/E3KDuIFWJFcPV95/hk00LMc
	 whleIVbaJ/VxxT8GKTSM2REEqAbpHPAkvcw7R+HVwDsLBq3JT23eSFekhajQ19R+yH+ZD
	 3jSI8JOOEoBAclfRcrwcTsG8TCO1xdI/60Ut0gufOCRVY8RPjM3Yw27Execs1NFyAJm7b
	 GopPiCU4Xayw6XngJb9P0OPPSeGHSes0WdwUGxCrqzaJePhwWsxleg+PS/Wk564i1Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rKExbE0kAwKE9y4D18S5ZHWBUF51rJ+lAo5KGqeJQT8=;
	b=nmu2N1gX/XPsf31cipBXobzcCU3bpR+FAykzmok1erNzb/8kiJLfLbn4AGy2qyz133cS
	 MCVk5++g3au/hfmDFcyeKj/nNSPNLI4AmvOTdlrn7wo2ImNl3sHURJooi29O4ErudiT2m
	 G4TohnkNUf2YY8uwqnl4cNAk+FkD/3/e4Y7riFI8tXXY98ERDDiUCCk6lXbChfpJTglmH
	 6WvhBjvNrJ2uaYPg2yvneEoElO6T+V1j4oXaevMpxnbCuaqfpT9Dru5m9aTyqA1EVBEIs
	 LkEkzFaBHFaE+cMBH/aufOvLraeFMpOi3S+5rGiy8SF4P1Cj/loDgMwFdHhxLcXJQKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lOq0BWj1;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC8C606A31D
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 03:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lOq0BWj1
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so703837c88.0
        for <io-uring@vger.kernel.org>; Tue, 08 Dec 2026 19:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786098; x=1797390898; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKExbE0kAwKE9y4D18S5ZHWBUF51rJ+lAo5KGqeJQT8=;
        b=lOq0BWj1tioU7mO1gpKBbzQuDtcz+POmCUJaUpYt6w0bHM6JLkqapqPmiq4e5FYN28
         yTtE86HYBrS6546hewQD+0AQNNr701Vj5OKxnfcbtamAUk+8nHEJFX8twOtOw1ziP/Q7
         XYEvOnzwLqa3ondcK2Yu0g9RmKFzjXefGHjvQXMjKofO1s9jImvTdpkbZDOALVOJ9TW5
         qmjWVUKZwPOk0+RNF5PfaYpTN4J4JILIw7NBkra/hPk6eI/p5cfkAdOc+vrimKEuO6aH
         Z1hJNmFkXbkR4XL5WEHMeXYxXoX0/7/HtucIzz6NyWxRJoinOxOndDN9WvBPlvWJpkbo
         Nq4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786098; x=1797390898;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKExbE0kAwKE9y4D18S5ZHWBUF51rJ+lAo5KGqeJQT8=;
        b=LaRvcD1wPLUOkXq2xqJ/AyST5wd5GLld6LsG5frHVuLq2SzOIPuVcOpkHP5IZ9KeZu
         56x3RjxGObLg3Lh0d//4rlCL3NLfoEXV2YGgGvOxfnCrrF1CS8QimJNrbSEFHdMfUmoZ
         k2t1O7xp2qbwEMIBn7kj6uvIM2FqOk10aGFw8jiRxwn8+nudGjYYG+Igq0knfpYucYQs
         6nsjyhUJO9RysUNQhcT03LvNWSnsnKqotHd0fMg4lG60xd9hYycYXBLaOt0IiX736mxW
         Vu+hEJApWf63GuP7TJ8Pk8MGeeqzUkcRjZylh+yWEINNwLGwcvLHITYDGKRDpArdUvpf
         eyLQ==
X-Gm-Message-State: AB4q+uF8R2cvUrHeZm7fvarZ9Ad71etkecHRXQbQJhRppLr1NeY69R6e
	8C64UvxMonT9KNiEu+PZz0VWN2UhCmbNpmA5rIrySXv4t0Lxt+Vchxp5shl9Ma6DR1/bdaS34SB
	GxYh39dQ=
X-Gm-Gg: AZFdTZdGg+OFeq/h1nyXgKIr+Cw/XxVHvBQqOHYYK5ka9ek8JmhjBwwYosrLepspnJz
	8z4xQeTjWCl/BMI+LvB8uOb72B+aI9n5wB92mbSg7rcR+iiYiNUwXuWP9Y7xaxLxeBdCVMH7EzT
	3/IzW6ey51N6zH+w3Ejz4j8Wg0MqccPf15PIAaeIAI18g8mIn3HWpj0cSLWaN3QiX4+qyXnEmVN
	Objd8Pg5obhjZChCVJ20RdRO7mupbYTZXFUIc9UVDyNjEeMLgH89zFHee83NhYEYfF7oLjB8DlM
	COsjzagepJQgqae+kx+vU4K05unfBSnCZPpLKdsgTP4pNSdkZImhsPdBRH3PKm2iV+FbUY3Zt+Z
	snrAPlhqGgJab92MhtYgFWDDqFpual9XbJdMPCaALIld+DJ/oxpvtdBwM4aVZLFGFkq2LqNteck
	wwp1tpPTozxurcJrdhNnwFdEuxCG9IIRi0K5hlTEpuxLLtpLl4wVXjXYplZmpKTyqy/iBF1EvXZ
	2ttqBlot5NrHn/oy84ISp9OXSg4jTDbydqk9NeXbmRDIt92TSA4HRh6JgnxN+s3N8HPphSipt5d
	FBRT1dmY3Ix9gv69xXW/pG39ysgWXw8UrsLq9tvECj1Ly/c0gbk9hkmDX7qd745iJgGRlYcRMnZ
	Vb3ZamMXxB0Da7e6r2RDGuax26GPo9OAUhs+IKCIA8mNDua4=
X-Received: by 2002:a05:7300:ff44:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-389bc548492mr1296862eec.8.1796786097912;
        Tue, 08 Dec 2026 19:14:57 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm2876364eec.7.2026.12.08.19.14.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 19:14:57 -0800 (PST)
Message-ID: <61f8241d-d9f0-479c-be44-7cd96296b279@kernel.dk>
Date: Tue, 8 Dec 2026 20:14:56 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] io_uring: apply worker limits to existing task contexts
To: Shawn Shao <shawnq1@163.com>
Cc: io-uring@vger.kernel.org
References: <20261207144349.4092830-1-shawnq1@163.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261207144349.4092830-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 7:43 AM, Shawn Shao wrote:
> Hello,
> 
> __io_uring_add_tctx_node() applies a ring's registered io-wq limits only when
> it allocates a new io_uring_task. If the task already has a context from
> another ring, attaching it to a ring with registered limits skips the update
> and leaves the shared io-wq at its previous worker limits.
> 
> Apply the destination ring's saved limits when attaching an existing task
> context as well. Read the flag and limits under ctx->uring_lock, as the
> registration path updates them under that lock.
> 
> The reproducer registers a {1, 1} limit on a victim ring and compares an
> unprivileged task that attaches directly with one that first creates a decoy
> ring. On two baseline boots the control creates one worker and the positive
> case creates twelve. On two patched boots both create one worker. Both child
> arms run as uid/gid 65534 with no effective capabilities. The patched
> vulnerability-only harness exits nonzero because its positive assertion
> requires more than one worker; the observed 1/1 counts are the expected result.
> 
> The Gist contains the reproducer, initramfs builder, kernel configuration, and
> baseline/patched output.
> 
> HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
> git tree:       e278a1c710c228a94d5da930ac0404597987c57e
> source version: Linux 7.4.0-rc5
> architecture:   x86-64
> compiler:       gcc 11.4.0, GNU ld 2.38
> QEMU:           QEMU emulator version 6.2.0
> 
> Gist: https://gist.github.com/shaos26/fb14c58124ce1b809165c1059350a103
> PoC: https://gist.githubusercontent.com/shaos26/fb14c58124ce1b809165c1059350a103/raw/3a5279412c279d7258f35fdf4b652c888b6b0063/poc.c
> Console output: https://gist.githubusercontent.com/shaos26/fb14c58124ce1b809165c1059350a103/raw/27d2b8c705ac6389a659b3171760dd58d95ad710/console-output.txt
> Kernel config: https://gist.githubusercontent.com/shaos26/fb14c58124ce1b809165c1059350a103/raw/39b94c93dfe48facdbad39f513506d2df1040007/kernel-config.txt
> 
> Thanks,
> Shawn Shao

Same comment as on the other patch, drop the hello, links, all the unrelated
info, including your 'thanks' sign-off. Then resend and I'll take a look.

-- 
Jens Axboe

