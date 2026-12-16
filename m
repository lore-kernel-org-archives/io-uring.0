Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393420;
	b=yS1vBUjRgTpivRpOKx+X2XrEuAaaXWQknK7PJT3E3UjrsEbL/v80+RF6QOe4Rtx1q/5+
	 0WsfqSzkm3M/67QAYgI6zcS8And8HWwJHh+nz3L6RNq+kENHbZRlD1pT3RwbWlkzf9y/I
	 JhOD2+UyWx4wVcL25JeamxvzYwoSLbkTtJZ+klTDnST5CX18fjOr8gRDWGY4ISMwrKWpo
	 BzDH12An+X5FkWbcU+ylmtW4kEBJjOixvnu+K0+t6Q24yLVpd2RiKVxiLrzTHrV9r+qZ8
	 6ywFT0+tgpvW6xfejsGrtdPQ8yIeAnzvMpxj2W4EYgf+12DMFEu+YZUkG0UWF++zvfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=9DGJqYXotL9GmGfjcCzskL0W3syMQinlV+3e4BXpOWI=;
	b=vm7XoRJkgn7ejDYEfg0unb1Od6rbV30C8H5UH/QY3lR9G7z1hLF3P5C4YPRGovJyb0xv
	 56c+aT5y3fb3k/smjnomL0W0HiXYVR5sIjBq5cFvg0IuY9XOQxiX9e/Rb3dKkQDPQUy5o
	 6pkxlJrlDd6/6Fkq4KbdEoJETpREvt5ehGzV+INS5F+1M/BNLZkJTUNf732cT2gHW7tc4
	 qujXMhsFV2mhgrNd6/cgYRm4ixCftiTzXAKkbC7nbr0Ea6Dc97Ysp9IA+iOmGqD0x8i7b
	 mgekZ8k4PGGqX+iUg2W/1UL9lEJGlT/jyQ42YSs/wBQQYg1XlRXCPg+Y3NVl3rFbhxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vn5F85qF;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A73606A321
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 03:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A73606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vn5F85qF
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1445928c88.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 19:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797393419; x=1797998219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DGJqYXotL9GmGfjcCzskL0W3syMQinlV+3e4BXpOWI=;
        b=Vn5F85qFYuRIxPcr1SAjjbHd5EHbPt4n4IA+fNozT9doJo/tLjFqo+mpJtNbihDvuj
         yp8jBU6pbHUNt1YpFM18S80CZG5T9ZMwTKvcVaArIsCIwruF42QuYhKG1K9Ll+vGar/2
         MwJczsoWOi89mSld4dDQSlknmURQI9TcTP+x7eE8EAPwk932cOkKsI7c/JRF660kunM/
         NU/ZHAD/i1hJ1+HTH2mFyr7E/8zoolYy7CCW+Sg0i4x5xnKBydKR0/TywcdZrwRKmFG9
         fE2tBT3roYg4vyZ8WSP7+FHm1cNizM3oSRV9U+0llW8o8Hx5CeaiiQ7TtjHFAkZGoKyo
         TIQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393419; x=1797998219;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9DGJqYXotL9GmGfjcCzskL0W3syMQinlV+3e4BXpOWI=;
        b=kRb6pIkF8x2vRACodNp5+YGZvxGIwysRFoAMOnpc7caFAnvW06ElMAfjxQiPWHMJZY
         cwRyCgEyNjLrJY6IxA/5tqiIksZtlq0b0Ud0FbKQtAik3958ZC1qZKkh0LnnrSRuYLL2
         cZEwdIAia2NJcsBB11EmXbJIs7jc02HnLzfo6BN2ixMPXWdj9wX/JY9LWXBi1zS/xh7T
         5WiVdxYIlRZXPFi0eItVAHRosIt/goG+crgIfITcghmu+LoIfKFGihji2XpXTPNIcoTY
         gD/Xvf+ijsohBRxtsz6Rz46TBJ1vDCojG0WZ3TgMPHOD3TmMYf6oewbeSWuepGk8Q9mR
         AJxQ==
X-Gm-Message-State: AB4q+uF3ZCa0q0EXZlaWGBxc4ra1bRdJLUcA3mwoICmC4KNhwIWBtL7y
	GIw9YbzcfP3Csp04Aw6MEBvSXfaeJyPMk9ymVgrWtbLgjPNTJOL/1ffKcxKisLmhF5IAcR+MlHL
	oMPM54Qg=
X-Gm-Gg: AZFdTZfRiJTY2pfKLKBWDuQDy1PzpvPtCXdO7GaOgcjlo4jrqqJCrWFK0rGR6N7bxpu
	lU4dUheYx7XOj0voCHcjg0nsWyH3+B44k8wfUIJr9g3F29yKl8DNF0j6R9gbre0+Q0/rcTl89d6
	6npz4FP7RAqEFTF9RK1ZNbXPKlseusaaU01/ZihB/vPhwGYlKs3L9ZOHQ521pchEHS2BxYaAhDH
	ftoy6uqS2FgyKAGEcKVc2NjSp+9TLpr67Ptv/RkgHxBi5fN6R0tKZyXEvpAxHHWGZPwyiF0DbAa
	wtclGhYU5NBhaZq24etASgK7VqPJ08VuD3hwjrxZ9MO0J+DIoxtWTPFwWOgXYC1R705CsTTfV7T
	fX/jXwpohBS3T7g99UOuMQ+umXfZE0KZpsCeSCxlhw5selwBxQbGIhxhVD0gOC8GqBr2gPPAs+3
	mjMOLx/4Nb/qnNEcGBv5qJ91oTQv3YPhYNj8cV8HaakPuCD1gErOunL0ZdzcFRvDG6ZPSUVE/fl
	KkO+HpyRE5eY7mkFcaYQ2eWo8sSlaGXHMUoEJ1UvtHo8CN/XskViR/dZR7KSVXYb5YB2e+pzwOY
	WDvJotjiglY2JrxckB/lDtD+XuKGbDtJcnQiVUEuMbf4UwYVTGxPPxf1LkIJBEosURRLBWwiIqV
	LJDhGxshoN7IF1DAsCEtX45wydyzGOWK88VeXzOFUPHUrDQbIe2Q8jVJQB65fJlIrKK5yWg==
X-Received: by 2002:a05:7022:282:10b0:1b6:aa23:a37c with SMTP id a92af1059eb24-1b852b056e4mr1702767c88.3.1797393419189;
        Tue, 15 Dec 2026 19:56:59 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm8017152c88.15.2026.12.15.19.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:56:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 Pavee Zheng <pavee.zheng@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261216-patch-fix-vfs2-iouring-bpf-ops-unreg-v2-1-13ef7153bbec@gmail.com>
References: <20261216-patch-fix-vfs2-iouring-bpf-ops-unreg-v2-1-13ef7153bbec@gmail.com>
Subject: Re: [PATCH v2] io_uring/bpf-ops: serialize bpf_io_unreg() with
 ring teardown
Message-Id: <179739341829.284843.14721890123179309056.b4-ty@b4>
Date: Tue, 15 Dec 2026 20:56:58 -0700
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

On Wed, 16 Dec 2026 11:35:51 +0800, Pavee Zheng wrote:
> On !PREEMPT_RT, bpf_io_unreg() can race with io_ring_ctx_free() and hit
> a use-after-free on ctx->uring_lock during mutex_unlock().
> 
> A mutex must remain allocated until mutex_unlock() returns.
> bpf_io_unreg() holds no reference on the ring and relies on
> io_unregister_bpf_ops() to serialize against teardown, unlocking
> ctx->uring_lock while still holding io_bpf_ctrl_mutex. However,
> io_unregister_bpf_ops() first takes ctx->uring_lock without
> io_bpf_ctrl_mutex and returns early when ctx->bpf_ops is NULL. If
> io_unregister_bpf_ops() contends on ctx->uring_lock while bpf_io_unreg()
> holds it, it can acquire the lock as soon as __mutex_unlock_slowpath()
> clears lock->owner, observe the cleared ctx->bpf_ops, skip
> io_bpf_ctrl_mutex, and free ctx before __mutex_unlock_slowpath()
> acquires lock->wait_lock:
> 
> [...]

Applied to io_uring-7.4, thanks!

[1/1] io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown
      commit: 639dff83d8375d57a5cb0b1fd462101638433da3

Best regards,
-- 
Jens Axboe



