Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126683;
	b=NINvJghXG4EICH/BNaR8nTdFG4HQwhBCrZQDoR+NSu3OqDxSBj3TNT3AjoOc9z3iEJfI
	 GDODKXmuZgAqi/ABpMlDOF1KM7MOjHiyLMoKEu07DwoBl1RZKha/lCaKyD1NnCJKi6UV/
	 6hfFBiFYLP9owrC0+j9KEVD85F3Vi8V3JLUeKJqH2+tggvWfDlDgjR5UH07Bh2X0RKsj8
	 3caJuewvpTW4AC7qIPWBw62s5dpzc+O4aD8yCsCS/tS7mqGHaF63QOPlXPT9GD6ErxtR1
	 Ak+B+cSDygriyLHs0RS/Nnx0wT+trZQnBuDED5k7oJF1cjhaBFiruWKAWR1JQ4b1G9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=2BrxoPF8//MG013q8mV6Yn4SXBgfsfuRyBL+NhSsf4E=;
	b=xRvvmuxt0x2dsK2BgY1WCED8WkX7KL0cRyaCnc8aY9fDt7GkNZRVhgurxSlROi+uXS6u
	 KK0A7hcmQCDvkNxJKh0raFdlGXluNFMD6NvQWofYBYxSeFn6pf5EGz1CwAF1ctEO32WCe
	 cwtT1wuJVkGYcsnfJ2ynB2hE/5ADa2ieuRz/oYChEB2XPUSED7spD4606RuUk5KVMJ2Gn
	 shK9JVpF0Tm0nCa+H8JatnVYo6U3OkiZl1LxFSaGrsre3jvtauPONpVnL1kxClHli9zff
	 fk3bS1nWgmAccxcNMi3Iao34J8iPZFGzOKgs5QrtMdF4a/cvnV8C4msYEYVCJja4A/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="WU2YaU/i";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDD5606A33F
	for <io-uring@vger.kernel.org>; Thu, 24 Dec 2026 15:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDD5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WU2YaU/i
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1c00498b978so1771729c88.0
        for <io-uring@vger.kernel.org>; Thu, 24 Dec 2026 07:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798126682; x=1798731482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2BrxoPF8//MG013q8mV6Yn4SXBgfsfuRyBL+NhSsf4E=;
        b=WU2YaU/iAxB5fIFHU+uCOEokokXc1xWuLd5ckRg8FYvLQYB+HcnMcIqiArwU5D6Rhb
         OrtmT/ZykI7jqAoF1PCuD81yNDyRSuOPIAlmS+fqTOA920A0YE5/zpZ2If90IUruiN8Y
         YISyvrn0pVS0ASes1juzPRmPL0NVdQYuaajjdGASBzWt4bc7Jj2IgsAAfBvw7SE0seOs
         uJJ/bJyUchkofoaau4+/STGuE9vjJitzD4X94octSTlC/n72hvvjNK/pxoQKPyD6E+4B
         VoKUfTUtwep66BFMn9ZDKYrgMKRDkiESOMNICsvYvZ90urEh5kEu/E2BI7i+OUJccHml
         A8Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126682; x=1798731482;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2BrxoPF8//MG013q8mV6Yn4SXBgfsfuRyBL+NhSsf4E=;
        b=nbxcLPsyF1j66DhaR+5zm/3XsrQ3eMXixUGqXqcHCoosqdXcVVpstLF1tceBECTgsb
         oS5Q1DkW/nf6f2ontZUodiuT8uC7SNTWIiI+xajxv/K2OoU4nppVRX6w0noTaf9zrN3t
         2w8ENqnOr+Jg4MdimEm//NcgPlZ5/KT73OZwYvm1LYwkW7t5p/eSjoDP8k4X6HCmSZrf
         6Fm9UxL4v/vTUAnE8k77yo35SDowuvMBioVbVf2uXCJnRoJRhA5+8/8tydFePV0PC5rm
         h58ujG7PsTuU11uJj3KIvDs2BgapsCIX9F3wc9Dtlch9jMf/ziKbxjC4hD/jqM6ecHkr
         znOg==
X-Gm-Message-State: AB4q+uEWTnYpMb4nXMALAi37zsYojq+mUrUfR7AH0bveWuXs8xmxnvws
	Y50FQXq9UDrGtvfW+hoqfH1uoacvJ2yidxAsd3cfmUmiIuoDMbrSNyEdiI423yx5dSPzVZS/QHz
	aSr1M6Cc=
X-Gm-Gg: AZFdTZe356IXPxTwK30jzQwh2EIDgqTnbKnwa1uSg88uLjFGw4s1Ous0apEkd9dnQf5
	ySVH90y7uYHkGaqCZ4PW/PfkN6UyWnL/IzzMaMRRd4hn1oGJDBcZa1TQnbBZCzAZIqn2KtucIyU
	dsPOUolJOh8FpAouejMLepBRyAn6NgokZ75O2i9NeY8jnjCoOYcHXkrIEB++K9I1Um953x0g+Mz
	adOwLeZhOnpzq6LScqzKG7UXbZeV63DWdTZ0R6C5rjfcZBKtjIH1oOtcliUcqW/X6T4eXZcMZ62
	7DRUsbAVesKb8Ag2zenTayguhiDbRA5TlhfXXz9uXuilkZnpFVdfnJVbmuY7akUb/nfCnUd6ipi
	y3Ekuz5fw5R5ekSsUavStF57VzKuwRNUvlIy41vtShq86LouRGIA0WbZ/nW9U6oolQMeG0yPeOr
	gdVKbjooCj5dudTcpNu/xqLgElY/ZipRKEG3dF1GHXrY7ox36U/kql2ibrTBUoRTeCeyfEGDIEe
	5UNRNTHoDnQmxhPuDPhYc/5rPdDzFXbiBETwOQrCehpZb4MX9RmqE9tptwUcXYdVsYuu4eZfY/2
	qi5L7C7nLEzM/Rq5ocFB7GQHeECIPbTHThdFpO2P8pgvXK5bMwwnSWA+0yM29eaJ/F64ClbBGNq
	pzkJBjHEmevvP6nIUFgUkkNYFiI7xuO8ci0cY31JIXsyZ1B0rbZtuqxzxBjQcqBwTQeFtKVBL
X-Received: by 2002:a05:7300:42c5:b0:386:ea18:7868 with SMTP id 5a478bee46e88-38ad4836f47mr11375519eec.2.1798126682218;
        Thu, 24 Dec 2026 07:38:02 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm19066471eec.16.2026.12.24.07.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:38:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring <io-uring@vger.kernel.org>, Jens Axboe <axboe@kernel.dk>
In-Reply-To: <900a2f95-9c3f-4a26-aa16-a21f9687b9a2@kernel.dk>
References: <900a2f95-9c3f-4a26-aa16-a21f9687b9a2@kernel.dk>
Subject: Re: [PATCH] io_uring: point the tctx node at the tctx rather than
 the task
Message-Id: <179812668158.143051.14859874642298909862.b4-ty@b4>
Date: Thu, 24 Dec 2026 08:38:01 -0700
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

On Thu, 24 Dec 2026 08:19:47 -0700, Jens Axboe wrote:
> Everyone walking ctx->tctx_list wants the io_uring_task, and gets it
> through node->task->io_uring. Store the tctx in the node instead, the
> task is tctx->task for the one user that needs it. A node never
> outlives its tctx, so the NULL check in io_uring_try_cancel_iowq() can
> go as well.
> 
> No functional change. This is in preparation for thread identity
> handoff, where the tctx moves to a different task: the node then
> doesn't need updating.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring: point the tctx node at the tctx rather than the task
      commit: 2ea6d3a374a4c1636e951c596c160a267ada1ef7

Best regards,
-- 
Jens Axboe



