Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600114;
	b=CnJyxOYBbdBkVw2mavPOeced5REwGoQLiihJIw3zwv6ZFR6BBi2OriDhCmggvP5GP8KC
	 ldw7utwc/o77Hb3nQAL/AoiH1cRt2ymggWlKKdYx7X0Sf8/P95No0Kbzj+DeoULVAog77
	 i14Fyter2modrGFq0FimEWaYH4xVcwB0ZfASSEvLl3OmIz+PscfkpaiKTpXNuTzRyWWB6
	 I2mE2ebwD8NyB55StNYJ5nMpyTuwaYpnPc1l4ogw0uZYnGg0kCDbPkrT4JHi1ptfvz7pF
	 NXOP22P96dzeiRBZhQrTzhqvLRvv6hlZIoFHR6gL9VUUeAcj7PXbh+NjtxykMxzgFmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=NmQQNiwDj/9kO0dI9MujM+h0pwNKUYrpP1ChPdbR1/A=;
	b=qcvZzVlPu4HhGTDAvD9sLuwz0bGFS4XId7wt3f4AKx65sX+6ZIZfn35bVOEqtvXuz9aE
	 ttsdLxfbTEaH/5xODUPlD7Lu6dcj/OWRPkgrZF01+DR9TgmgEi1ZwCODG3QKitVmSEss4
	 RIdJXxuTv6IxgHswE8uMzUGS1TPHgoiVGD/JwsnBhQAk1OGVKg+/LFXVv7CQ4XWkd8BaM
	 Ad+UAzQcGA5OTGgvOzfliVGfXzNxVonx45UkZE2z5VudOVTGGAkAeESvd0uVx3VlQAXsy
	 DSKZz2A9cC3zaiMXGmmphym/n2m5HrvO3QhOVpUpWZEVxVSG9FwhATvWr2GaRRde6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UQeHdvKr;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE55606A336
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 13:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE55606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UQeHdvKr
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2519174c88.1
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 05:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797600113; x=1798204913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmQQNiwDj/9kO0dI9MujM+h0pwNKUYrpP1ChPdbR1/A=;
        b=UQeHdvKrDq2Jq3RX0N+Dmx9w6VQDcNyiyg8pbqvYIzNgNdcq1oNUWSr7sKO5ZZ7zGX
         kXZmgKo31wbXOFzh1OnV5KSHYGNayEfltmQfKeLZyRrHiK3wmwpfVFNE6vX7aetNGq6/
         +D/up5FvspaESlIjPM/HfPV+molFMhd/WaLDDg/85hiGNIh3O4cbLQ4goHQ21+VafeI7
         hhUYYcP9cRwI1PfZCTNQLSsgj0+VIG4zetz0BLZFlhN60UV9WNL0tGl9Sz40U8F3/X+9
         WgiKCJGLY1uDR8FR1ZMqG3W2cT8CFSnB1vl9vNbw6SRBNkLdfGa4uYKFPnOklFzH/EQ8
         58Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600113; x=1798204913;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmQQNiwDj/9kO0dI9MujM+h0pwNKUYrpP1ChPdbR1/A=;
        b=jNeW8NnxYNHLKsdYR5ejBVV57H6PjsTC7htqlkEM/aQJCO6I/z/qWPxYIIjS+XN0I9
         mqHmLBJsQd0vXesGDDQV7GgQJ7upecI8d8PVx+GhmoxwBy6TWFXhNb2FmG7bbwFUi1nl
         dUPbp3H4R8xQc0BaOrOjVc1Sst28T2f0tS2ZvHIQzOOAG+aeH3kjurM4UGCuJlM2Wkmw
         XsN8BXikSC1Mi68zJT2rKUtsAgW0Ngz0dWyIgvlmjOtx+69kigkF2uksfwkU0ug0JrBg
         7b8YLylFw2n0qt78fvdUZXj3GI2+Sic6S12wNkRHKQfzzUHhuJ3kGHXXw6/Zru0cEiQQ
         ezfA==
X-Gm-Message-State: AB4q+uGMx7AAfEEY17sxqZndagpF49WxUeCSJD032a3LTFvBCz9mN9iU
	OL/d+mRFkTeWbZ5R/pt3rz/oy2YXtgBE5bO9S2qGvwewfcBCAl2oSFqz8eCVKcOkTLnrwGCHdmP
	cGO7b4TY=
X-Gm-Gg: AZFdTZcuHi5hoO6MvXAnxpHYus9uylInIQ5yqtTmX6FMArcUEPeKGiG21+T0yLjuZH2
	a7TjfKNTyuAe1iTeMXM8yJxqMQv/rBkD7yc9p/osPX3mBk/yQBPZ682OSEpaGBf4rLus/gLR/C0
	Z43oKRi3HwPJL6CzZEdTnVm76kfxOM/KEpYRAurwu4ypbL2lA4ljgh8N4UvT04B9KjAzoTfqBJY
	PMkC3gJM1V1oI26ABlQSRfU3dZwFnr4k0oM1y9ymlT9oXjcapQuZAsfnlzb4aoHTLIqqvEGtaHt
	3KNTsQV8BECYBtZBv1ByCOzGj16AGWxGiP4TszVHJC/LsULPg0XvWvwUBhYNd6HpWvnN1pkW+ju
	hhRgt0CX3Rv/vhe4mfj+IQn8ZfdL1RynJh/0VrtTJefJo/qO6HeQJlKk4KqozE5AuyuUVCDvteB
	j/hj1Mq0FBUmmYJpAq0DknroD1ibHBcDS+W0sJOmSOH5Jr3Gbs/QrMyaRQIF4IoQq//8wvfVtAx
	KSCaTWexe4b/8/OKE8DYgoafm6y1gAYdJbaZidBCP/lDyee6oe04OvsoRTy9KLHPYjcMlGayP6N
	7Xkq0vZkUyi4L/xF/Be1GjLlRQ3AvbUoxEGPqJINtiaJAlSvnR3CHXjdO0oI+7Aq9jEei+MnJXW
	xkCddeMKSqWZyJ+vTbEcQA8dWUzaeO5Uz33VCImd+tlgGEbkwItr7gDsD3HhIrg4kMOBSOg==
X-Received: by 2002:a05:701a:6987:10b0:1b7:7753:28a5 with SMTP id a92af1059eb24-1bc0788f36bmr5073489c88.7.1797600112605;
        Fri, 18 Dec 2026 05:21:52 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm27176184c88.11.2026.12.18.05.21.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:21:52 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring <io-uring@vger.kernel.org>, Jens Axboe <axboe@kernel.dk>
Cc: Josef Bacik <josef@bacik.io>
In-Reply-To: <3fb0a62f-321e-4ca6-ab84-0287c6f8ffc7@kernel.dk>
References: <3fb0a62f-321e-4ca6-ab84-0287c6f8ffc7@kernel.dk>
Subject: Re: [PATCH] io_uring/cancel: let io-wq finish bounded work on
 process exit
Message-Id: <179760011182.623636.9060453829758680853.b4-ty@b4>
Date: Fri, 18 Dec 2026 06:21:51 -0700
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

On Thu, 17 Dec 2026 10:44:17 -0700, Jens Axboe wrote:
> When a whole thread group exits, all requests are now canceled, and that
> includes work that is queued with io-wq but hasn't been started yet.
> Before that change, io-wq workers would finish bounded work, like
> regular file writes, before they went away. A program that queued
> writes and then exited, or got killed, had them completed.
> 
> Bring that back by having the workers exit before the rest of the
> requests are canceled. They finish bounded work and cancel unbound work
> on their way out, as they always have.
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring/cancel: let io-wq finish bounded work on process exit
      commit: ecb0532fecca94ad6fc2ebdf786784918b101cfa

Best regards,
-- 
Jens Axboe



