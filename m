Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734962;
	b=oYxDHyAQvmDFH6bBy56yThOLxvzK9tcH/bicAr1ykJXZtQ0+7qDcMdYiGMU4xxEqaFze
	 HwUtPdkVakp2vtJntbedyzJf2g71RGz0BJMDNTO6unLczFUbvArpWENWLym5AAoVFrmh/
	 awkYQgWW4z4DsyCdeNIYqZ72pGHmugfbjrNi3CZgRo/cNWFrJmk9eXQEsv/JkYhME120k
	 I+6xdYMH/3kcAOSXYK9HPpDQlCbVCW/9QgKfc64h4+YGohtiuXUH7up16+yCcKICgySRh
	 OXR9VJlfvNwMD5p7jgtSLeUG0knBBHvH9EB1nmpWwN8fESL+3K7R9IiMKDa/d1ay/2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OHAH0XCdADyPGj6AQ77Axfi6sIniv32amsziOInj7Tk=;
	b=NfiBoPEjx1GrJKU8kcGyFTaL1TqmBj1IbNjSQat1fJWtffUbfWv1oxp3hQ6acZUAT+iG
	 QXtRedY6GMP8gXMeiTwCCgbogwEmKFpm71LBswlzVkzr1E1tuwCPgRAK3ou3xNvGQCNEU
	 d9eD9CHnQCk8IYp6u0ugeVqjljNRZ/mPEYq/kFybPIbK2/w0Di2gW7rs+nvY71+JreYLM
	 q6UPVzNiYBZYWIOTvcIxdaZiAwjZm5aTmv3P/6IGPe1rv7xnH3CP6rJIqwJjyGBQqceFq
	 AU5VGRzbCMm7Xf8u7crgW4golMIBUHgGkbaZvjHrYZHJrHd5g/Xn6jOZGPEOgCHrhCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qEYc0A5X;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE00606A32D
	for <io-uring@vger.kernel.org>; Tue,  8 Dec 2026 13:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE00606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qEYc0A5X
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so996856c88.0
        for <io-uring@vger.kernel.org>; Tue, 08 Dec 2026 05:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796734961; x=1797339761; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OHAH0XCdADyPGj6AQ77Axfi6sIniv32amsziOInj7Tk=;
        b=qEYc0A5X34r4ENrlxolmgQidz4EvgP5lGYlJZXMbC7I/bVMcjWB1YrshMc9hQYK+r7
         BfcH6iWKjNpoH+tpOL700ZTfZJDeFhe3KLO3DhLGLRb9lCKGLd+OH1FOWtAePCE3KWmQ
         VbKKoC+31ojv8/yenBxzxD7T6BhIOLz8IG1zXbm6m2ZXzkIbmpYRRgRpi1CtZ65pNvMg
         zdsIQNMwxuMKIDcwi0RABp9vGHyoPYiro8xVIGIhaQhKUaKyIe1KgRwU8bJLusPoB0AK
         JXA6dvBZxY/AE74apafxfd32lqEhB29ocYKl3oj0Oz/Kcods5EfZ0OkTcmnbLiqos9fE
         AEXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734961; x=1797339761;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHAH0XCdADyPGj6AQ77Axfi6sIniv32amsziOInj7Tk=;
        b=p4vHfpo/2G0+p99GttyaazW3nLeKlQ19GLobg3qRH38bGzvtgZIAO+TxfaeAjtGw8c
         VCSh+ZqveWLCaKvcYK3k8RcUxEAR1XHPiGNnUVyJgI+B77XXcB68VA56srK4TskxDIzs
         nit7T2k4jp98P2qDAMf2Wf+9S83dzS1Dvdz8j0TitKVTMaiVSnPYwgvBVthe6b4Y3+rW
         F4sJypqHUZOqb8f/JUDFL+Rg/PaE9P4M08Ij4GJhJlvbA/slUQrxRCVllGHXMRYXyJ6L
         C6DObyk/x+ToiNZkPBpRd/FvnarJ1xml9VhivCouY+cgowo7S0tEsSSYWmASJhOImO2B
         +hMg==
X-Gm-Message-State: APuU4Z8CJjlhbDIdMo50osjjQrjF+txv8PQvrLF5xyGXKxvr5ODjgdq1
	h1elxFpT00lIr5P36sJZDkHy2Nm6e1fJ6TnV4sOqnUfNo0ZhOJAVnvkKe3vYA7A1HiE=
X-Gm-Gg: AZFdTZf6cudFslAPHm1rhJA/KxiJUmhB5ZEEJsibJ749WEkJzGQ9YIChlHkB2tdZvj2
	hd7HYBZNKIwWjw7fq/V26dqcIM//3ZwM2iz97Id1PSLukz2UrCUDI4SZGSIemYKr6Jr6g78gpM+
	J07bCkTZuRoRn39NVhw54H1b2cVT8zvYlitOpL8pb9pTd0h9zK200y2g+8i3T4kjXgJMGZ5Ff/Q
	z5T5WUoUmY6e1r7x2JAmTuLpMbHY7zLFN1VsQBIdylSPUE8ByVxn+QrkiU05253VH2FRzR1+2za
	6S1I06g1tbAY6vw5CJCX5Wae4puPErrbVlyNe3gjNSU6BA43vAuziYU7DYzqDE7wDrp/hjDgjIn
	/mfUpMegJhJqVmocxaLMGgq1cL+0dis/pEfOGR1ArrnCgYKLQFrOjwNO4nSVz5bz38lU7SvQ3Lo
	RjgEUyE6Yg9mB0dbfjcfIjusBo5PHgwaRRHVcqivcxwbDseZP8nNmrPO7tOVc4Cya3HrfSkIrKL
	3RgKiO1FbFMIHEah941mMn6ECHNreiwvRn8Ozs/YZk+lWKgoinAIjiNsRaZhjHUvsR+4on1IeEF
	Zm7CdijQxWt4W/vJMRy3OjNVsnZgDgBXeXoGwRvPMPeRMqZXGRIKkPNgnPzKA2Lw2f1ZV5Gvadk
	jdjmJ14hAU5OIINQsa52oC8DgK+OQv1bx/Sng6t6Baclz+9U=
X-Received: by 2002:a05:701b:4213:20b0:185:8c9f:de82 with SMTP id a92af1059eb24-1b5d72696ffmr12492338c88.33.1796734961054;
        Tue, 08 Dec 2026 05:02:41 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm43948149c88.13.2026.12.08.05.02.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:02:40 -0800 (PST)
Message-ID: <270fb5bb-a1cb-492c-b85e-4443fff4eead@kernel.dk>
Date: Tue, 8 Dec 2026 06:02:40 -0700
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
Subject: Re: [PATCH] io_uring: restore fixed files when pipe setup fails
To: Shawn Shao <shawnq1@163.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208123003.2067942-1-shawnq1@163.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261208123003.2067942-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 5:30 AM, Shawn Shao wrote:
> Hello,
> 

You've done this before - this is a commit message, not a normal
email, don't put "Hello," to start your commit message. It ends
up in the git log...

> When IORING_OP_PIPE targets two explicit fixed-file slots,
> __io_fixed_fd_install() may replace the files already in those slots. If
> copy_to_user() then fails, io_pipe_fixed() removes the new pipe endpoints
> but does not restore the previous resource nodes. The request completes
> with -EFAULT, and subsequent fixed-file operations on the replaced slots
> fail with -EBADF.
> 
> This is reproducible by a single-threaded process. The lock is held across
> the copy_to_user() call, so concurrent slot reuse is not needed. The
> failure path also needs to restore the first slot if installation of the
> second endpoint fails.
> 
> Keep references to the original resource nodes until the operation
> commits. On failure, remove any installed pipe endpoints, restore replaced
> nodes and the allocation hint, and drop references for nodes that were not
> replaced. On success, drop the saved references so successful replacement
> keeps its existing behavior.
> 
> Source version: Linux 7.4.0-rc5
> The linked reproduction instructions pin the exact source commit.
> compiler:       gcc 11.4.0, GNU ld 2.38
> QEMU:           qemu-system-x86_64 6.2.0
> 
> The unpatched kernel returned -EFAULT from IORING_OP_PIPE and then
> -EBADF for fixed reads from both replaced slots. The free-slot control and
> successful-replacement control passed. With this patch, the fixed-kernel
> control rearmed the original eventfd and read value 3 from slot 0 and value
> 2 from slot 1 after the failed request. The free-slot control, successful
> replacement control, and failed second-installation control also passed.
> Both kernels were built from the same revision and configuration.
> 
> Console output (unpatched kernel):
> https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/unpatched-console-output.txt
> Fixed-kernel control output:
> https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/fixed-kernel-console-output.txt
> Kernel config:
> https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/kernel-config.txt
> PoC:
> https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/poc.c
> Fixed-kernel control PoC:
> https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/fixed-control-poc.c
> Initramfs init:
> https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/init
> Initramfs builder:
> https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/build-initramfs.sh
> QEMU runner and full build instructions:
> https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/README.txt
> https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/run-qemu.sh
> Proposed patch:
> https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/patch.patch

The fix looks correct, but the commit message is utter garbage. I don't
know what LLM you're using for this, but have it look at io_uring
commits to see what a proper commit looks like. In short:

1) Drop the link garbage, should not go in the commit message
2) Describe the issue, concisely. A good commit message explains
   WHY a patch is made, not tons of irrelevant information
3) Drop all the unrelated bs

For this one, it's an application bug, obviously. It's either passing
bad memory deliberately to trigger the copy_to_user() fault, or it's
passing an invalid fd pair. In other words, it's a pure case of someone
shooting themselves in the foot. Nothing in your commit message explains
precisely what the bug is, why it matters (or not, as in this case), and
why the change is made.

> Fixes: 53db8a71ecb4 ("io_uring: add support for IORING_OP_PIPE")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
>  io_uring/openclose.c | 37 +++++++++++++++++++++++++++++++++----
>  1 file changed, 33 insertions(+), 4 deletions(-)
> 
> diff --git a/io_uring/openclose.c b/io_uring/openclose.c
> index 29fe31f16a2b2..30fcb1a0ec9a7 100644
> --- a/io_uring/openclose.c
> +++ b/io_uring/openclose.c
> @@ -348,8 +348,13 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
>  {
>  	struct io_pipe *p = io_kiocb_to_cmd(req, struct io_pipe);
>  	struct io_ring_ctx *ctx = req->ctx;
> +	struct io_rsrc_data *data = &ctx->file_table.data;

You add this, and then you don't use it consistently...

Send a v2 with all of this fixed, and I don't want to see anymore of
these crazy commit messages. If they look like this again, I'm just
going to start ignoring anything you send out.

-- 
Jens Axboe
