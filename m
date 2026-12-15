Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376723;
	b=WLfgH2Dfst2YSSc4xttsnJCprSBYg/l+aG0CdtFp6CfsBWe3WqEMDupc+L/x75NLTSli
	 8rjyGW0dY8Qo3VyAqehj1+BTxZBbHHj6v4/jPRQ63E61mOnSEx20Y48eRuRCuIobCQCwD
	 bUa9ajD2u89Gw86QjOGN36CAg+Qu2woECeHHvOBZf9ATdwUFNakGEKYQq2IyjiYLYmcG/
	 tvPGGDis6Dg2xUYwOwLgDMCza1rDCaYobEjwVa7upPsxkUH4dsafpozrOEGn6FiRn49x7
	 QU4sCPARhyvSzevyrcmgtfL8AMWHWAM7UPsQlU8yLsBDY2xN6ZyBKElSnYMz3+tMDVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bHTdPaVeP6GgSIsavDI/jcqWW1aJN1Vgczmjt0X6ZcA=;
	b=aRSWIPFwYaqpztgBFtMEA6RTnrwXyXlKUbLfUDilIcLPPO31/4CNbAWqVI+6O3BMKHpD
	 6jYwNuIZmotIDe0FrxGd3wMNw1TKfBe9jYiBkOsJLzsoKq0vCaHgFwB48uDUlT/v54fFe
	 kk5j9JGvxyYWEQS/jIyJLS2bQc774PIhaR0RKSVGLh3e4Kz4EWSUkiY02oH2bHKyxH4F8
	 Atk/8rqOUpedWtdsBL/nD9kT9j8vEGbW8EsWAm0Ak6mzBAngWnApU0qY5L2hgt1n6MHQ7
	 CiqOkh5S+2G7zhHwrh3UYNmUoblIMwK2ejl4nGnd97bdel6c01mx0VGnwBiA4XA/d3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TrquMFMV;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23123606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 23:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23123606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TrquMFMV
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so691478a12.3
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 15:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797376721; x=1797981521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bHTdPaVeP6GgSIsavDI/jcqWW1aJN1Vgczmjt0X6ZcA=;
        b=TrquMFMV2lUCh5mibK8hmOW0OjbuJUEFuw4pJQuAl1mLninqC1JFsmT12IrZhwcP1y
         eBpnNWjnwcqbGBJN2KeijhjkDstbVLM+nqggWLJkyi8cO858hLnE1pHX8CNo7MTYdDy6
         AZu5fJWg0gzoVc74n5FdGsyvGiINmSnuLWHsB3IsrO1m8X9FiV8PV1PtmMjoU1C4LD9H
         syTXNQxIeXPcRBc01vDu3xGRwFPgdkgAOFeqsaz/Ks48lPR2uVCi4XUgcflcUt2iiYRe
         FEpD0hdmtnJjsGuD6dKbG6YqASxisw/6ZtAns3U/WaI6aYj9TQjDs2uE4Z5E9w2DkY+5
         e/lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376721; x=1797981521;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bHTdPaVeP6GgSIsavDI/jcqWW1aJN1Vgczmjt0X6ZcA=;
        b=ZFjl+ezCb4hdnctiKBv/K4Fi6gX804t5cfvwK9ViIOd+itOQOem9/Vj652IHHLWiy1
         2NSHFXQmWnZESEfXfHLkWTvMvqrrCnx32KYuQntEnx/P24MDZF1nazuRynfSevwv5nIb
         tfgNyGr6wWK8WS21z1VOT5fVLM4z4HKyChIYSoNMLjhOLM2aJFuseEcby7YePQal+HG1
         SSy4GMBrQyGJSbYaoOedoAZ4y1mR87YoyMjsBlNU/hj7pcCbs+8IHq+6lhNG9y4E/zR8
         OjXL4T8hZWZ/WDslTjC8obrlAFuUEU7AgiKSpfqbmi9ziSjyqchwZCfcV04qDfoCiX+A
         e5RA==
X-Forwarded-Encrypted: i=1; AL+hErFoH4adf5YiNBCymw1vPn4k1JwovlZ+gon9bc79YgEZajlg5Yq4xJN0oo+0eXu3G7oRLIV3QLwrIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGHKYyustckvpWn9WlHyWSYu8uvJJ6OXjP387v57SvrR5w7eO/f
	ELkX8k2HlogOhNbG3XzcW0Kpn8MwGtpcBsWhQamzTXXoUdJbP8yP9e5i+B77ZEZDIAZmYQ4+Lnx
	WnWc3jPI=
X-Gm-Gg: AZFdTZegCLy68KQSjInbGfFONvEnc6stjnaYvwsrkZZOR99WV+mevYIdpeymKEQUgdB
	RZkSkSEIVQ11ZFaifyeI9fKG8oG9QHoJj07hUYF1livK1R3PsziLq1T7tmOZPaIxGR6kkPCQ6rn
	+p+M/u8h+7XhFLQ130m10lSVRDKNa9BmduhErfiKiMbwXBvFY5zvLL/IFGqeAGzo0c6NOyPEqgH
	RE0b+it4MQp6irnMBoFPo0UhZi23PFZU3LRr1lK5xTrupoEUo3Ik9tR8XCDryDpi1z5LWJ+QZ+J
	5K5LIwlwRyfaSCTPWjAz4En/cOdEZ0g8V1D5foMnMXWtfH6raDMBGPGUjNRSku5HNx11qEHJvOd
	12FF6q+M3Lk2Jp0DzZw2wL1D9mvXSAqmypE5PfhcUse7Y9H+/s08WIr5iUQFD/YwMzfI5Ffl3YN
	xrFwhchZyIMT6s92/PhWa9xRZVtLd4EhWrB4l3W/eiGjrl021oQZm11WZhxns8RfJ0dfOQd2Jk3
	1Qs8G1weHD5hNP2zZUDY7w22FQMXsXhgUYx8USOkt1VvBEvqNXCtpwOkxDasU2lxXXiAc2uFsrp
	6YLihVVydnHVCyLVZy0oQdOOtrysVy0jSaU6LxCa7HxpMsKSvxoMhXMPo0R577xGSVD0ko2kB2h
	S87zw4o31zA1UO9re12XYB1rpKyrMQa4dk3e1jwpFlBi8K44B
X-Received: by 2002:a17:90a:c106:b0:3b9:48e7:ddb8 with SMTP id 98e67ed59e1d1-3b948e7de9bmr512277a91.65.1797376720777;
        Tue, 15 Dec 2026 15:18:40 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm6309487a91.8.2026.12.15.15.18.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 15:18:40 -0800 (PST)
Message-ID: <f137f783-a338-4f14-97c8-410adac44b79@kernel.dk>
Date: Tue, 15 Dec 2026 16:18:39 -0700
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
To: miolini@gmail.com
Cc: asml.silence@gmail.com, io-uring@vger.kernel.org
References: <20261127202501.14163-2-miolini@gmail.com>
Subject: Re: [RFC PATCH] io_uring/loop: add timeout support for BPF event
 loops
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261127202501.14163-2-miolini@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Applied on axboe/for-next (e00ba7334fc2). io_uring/ builds clean with
W=1 (BPF_OPS=y via DEBUG_INFO_BTF, PROVE_LOCKING, DEBUG_ATOMIC_SLEEP),
and so does a full bzImage. Verdict: has issues - one semantic problem
with absolute timeouts in a time namespace, otherwise the code looks
correct.

I ran it in a VM with a small struct_ops test (attached:
attach/test/tmo.c, attach/test/tmo.bpf.c, attach/test/tmo_ro.bpf.c,
output in attach/results/tmo.txt).
Relative, absolute, already-expired absolute, early CQE wakeup,
timeout_ns = ~0ULL, unknown flag (-EINVAL) and a write to wait_res
(verifier rejects with -EACCES) all behave as the commit message says.
No lockdep or atomic-sleep splats.

[RFC PATCH 1/1] io_uring/loop: add timeout support for BPF event loops

commit e8285e52b8f119e13a1209195816cbf04aa19646
Author: Artem Andreenko <miolini@gmail.com>

io_uring/loop: add timeout support for BPF event loops

Adds flags, timeout_ns and a read-only wait_res to struct
iou_loop_params, and makes io_loop_wait() sleep with
schedule_hrtimeout_range_clock() when a timeout is set.

> diff --git a/io_uring/loop.c b/io_uring/loop.c
> index 234045916..a5de19dda 100644
> --- a/io_uring/loop.c
> +++ b/io_uring/loop.c

[ ... ]

> @@ -28,10 +37,31 @@ static void io_loop_wait(struct io_ring_ctx *ctx, struct iou_loop_params *lp,
>  		return;
>  	}
>  
> +	has_timeout = lp->timeout_ns || (lp->flags & IOU_LOOP_F_TIMEOUT_ABS);
> +	if (has_timeout) {
> +		expires = ns_to_ktime(min_t(u64, lp->timeout_ns, KTIME_MAX));
> +		if (lp->flags & IOU_LOOP_F_TIMEOUT_ABS) {
> +			expires = timens_ktime_to_host(clockid, expires);

Is the time namespace conversion right for a value that comes from the
BPF program?

In io_cqring_wait() the absolute time is supplied by userspace, which
reads its clock inside the namespace, so converting to host time is
needed there. A loop_step program has bpf_ktime_get_ns() and
bpf_ktime_get_boot_ns(), and both return host time. The natural way to
build a deadline in the program is then off by the namespace offset:

	lp->flags = IOU_LOOP_F_TIMEOUT_ABS;
	lp->timeout_ns = bpf_ktime_get_ns() + 100 * NSEC_PER_MSEC;

Confirmed in the VM: with the task in a time namespace that has a
monotonic offset of +1000s, this returns -ETIME right away instead of
after 100ms (last section of attach/results/tmo.txt). With a negative
offset the wait would instead be too long by the offset.

The conversion is only right if the deadline is computed by userspace
and handed to the program, e.g. through the parameter region. Should
the absolute time be defined as host time, with no conversion here, or
does the program need a way to say which of the two it is passing?

> +			if (ktime_compare(io_get_time(ctx), expires) >= 0) {
> +				io_loop_wait_finish(ctx);
> +				lp->wait_res = -ETIME;
> +				return;
> +			}
> +			mode = HRTIMER_MODE_ABS;
> +		}
> +	}
> +
>  	mutex_unlock(&ctx->uring_lock);
> -	schedule();
> +	if (has_timeout)
> +		ret = schedule_hrtimeout_range_clock(&expires, 0, mode,
> +						     clockid);

This isn't a bug, but a relative timeout_ns is re-armed in full on
every pass through here, and early wakeups with wait_res == 0 are
common (cq_wait_idx is only a hint, any local work or task_work ends
the wait). In the test a 100ms relative wait with one early wakeup
took 104ms, and the program can't tell how much was left unless it
keeps its own clock.

That bears on the first open question in the posting (persist vs
reset): as it stands a relative value only gives an idle timeout, and
a program that wants a real deadline has to use the absolute form.
Would it be simpler to support only absolute time, like min_wait and
the timeout are handled internally in io_cqring_wait()?

The rest looks fine. The write window in bpf_io_btf_struct_access()
ends at timeout_ns, so wait_res is read-only as documented, and
wait_res is cleared before each wait.

Jens, do you want loop timeouts in this shape at all (fields in
iou_loop_params), or would you rather steer this towards something
else, e.g. a kfunc? I reviewed it as posted and didn't weigh that.

-- 
Jens Axboe


