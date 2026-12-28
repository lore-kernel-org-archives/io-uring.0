Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798470812;
	b=MYOecmQs2Ng2x4XIkAtHQddr8khcHV67rEvXWWVF/Fj93Vqhu9D6zE8t9CPMtXeOnE8a
	 AUJgPr8og/H/XfPUaAnTOyHBWfO3CUNPB89DPxsZtbfqO2vv3HrxItXiqx1qC36lmGByP
	 913qBQ+rl3cchiAkjGpdpOPMoaCnV0lbOD9fTAHGijnRXUzPkAhZ2lTNDkz4y4mqwRBPk
	 48I+ZBRwzudDjQsdFUWcUpVT4b0lVxZJtHJD1iUTUDPMKjOJE5JxVaA5bvHEoN49vUkVu
	 GuCBM/yr6wKDi6PqJrRCMkk/IWMSaKDl2ziV+vyx2kxF/PcHKnRPYdlvIzAT64FQazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZFWgTYWs65vct07su7RcDTRnMOFBv+OfCm5GwCOZ/hQ=;
	b=XxG2k+kS70s/2qXPfvI7MVzuCu27PMS9uqVD6Luh/u/bUoM/ULsGwYbxZ/n3tfb6SiCf
	 HLr6izKY96ltjBZANSO9zSC+4HqPy3XURm99dsRl06jNZ3SEWrPIq2/NIXNXpbhmc3zJz
	 4npic2plAE6XoSTKauJa2f2jr0KlotiBfS0JrH6S9HQA3IeuAPdD9vieDDB8nENR5TD5x
	 XE9H1crwZH3rJgRPpIPE4n77YNmpRIEzkTQVMD14hgAVHZSbd0dzTeGEq2N4cCBuBPHpG
	 B2Aj+OCkPFt+dGnCzPmhrrHkloIJ3jDyBkCZBFaZQSBCYbMctbA7TA1ng2Puc2nEL1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hthOYvEr;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AC6606A31F
	for <io-uring@vger.kernel.org>; Mon, 28 Dec 2026 15:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hthOYvEr
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38abd922fc3so8264967eec.0
        for <io-uring@vger.kernel.org>; Mon, 28 Dec 2026 07:13:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798470810; x=1799075610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZFWgTYWs65vct07su7RcDTRnMOFBv+OfCm5GwCOZ/hQ=;
        b=hthOYvErcfI4aFOjksok9imfvN22az+kqI+BL2mI2sjIZeuxBAfTstkXO0ISatzIaY
         RG6ulvKtPAA3Ix6dOBe3kk4VX/OqlpZwLeoy+noPY/FBJm3HCnjLOhjkYU7g8ShKv59U
         Wrr/xQe7o9EmBnl0KBgeeL/dj9VBUojOw1wfdlUVKFuljYk+0/qs9TtKoxYPVIYNPWsp
         x68I2l7l5ZOyij8m+twy7qCW+Dl4GeMakjJkaRNlHWgbsIOAi4nl+s0+ddGuJ07xhM6T
         Oqv3y2cG3znahx3EhECtB1FFoCabQXSUqhRxv4ffs5UEaqxBLwdtKa+Vx98IlR/XVDqi
         ErWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798470810; x=1799075610;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZFWgTYWs65vct07su7RcDTRnMOFBv+OfCm5GwCOZ/hQ=;
        b=Hb9wT+OchqrcGKIYLEKwivotmICYd9efW/oCEze5eYfeiAKthevrXbBmErgZ46mtgk
         3TuE8Y79L01ishznOAYF1SaIGsTR0NnbJlgsFnIQSFpXNsgoR8uSFvAAAUQF9AeFg5Uk
         piFjfX09US701N2PFSm4dguqON4+Ec8U466I2zZBxYpjrrtKyiiTez0JsobMjAESjPAQ
         ijqAH8O2QQv46c1HaopjXKO6sO2NvIjS0bK9KSTpDpaDc6rDj0dujt0J6UseTc0dhFN+
         JgdiNV+/FfaehEphrLigzTFW0wOi1NKf4hg40s+sfxnV7NUvQxp3AWKjBDQdmwffr2NO
         ejhw==
X-Forwarded-Encrypted: i=1; AL+hErEfNzyFp5jVG+7RyuWSwPU4l30SiX2gYhDIBtHTu0Xuh5uaEnykaewsgmOBfkljte8v0+flYjVHYw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFzGbMwFEKkBWOQfXG3jPxycQxzMWOEOxbYYRoBlg3TMuldnYC9
	PW4Bd7QxrfSXoTmTGnx9j3ZJn5s/kP2AGUGaPfBHAycUPRakFMIeu4Ut6Ig18m+tSZ3w9FpUX0Z
	0OLEZcjE=
X-Gm-Gg: AZFdTZevxBxlAWQcd/h7+endr7yuLoNAMBXrrV0/KV4W4torsYIY4HUGZnBU8DptIXn
	qd/y918rVabqag6VdaS7bC399UAgSYAByz+X/w/onvVjy92N+7FbRaJJn3RzRlvcw2thpkuM+U+
	rO6CkN0KsYrf8o7LnW5uXrzWHr6jxAt+CTKhhztrF7ulI7XU78No5m1Nn45fqclpKwMo7wuhcFP
	8e/6xBnCUDXlbv1t6rBzTcdtXoogH/2+DHzQw9V8W6F2V9ywp5GBmSgS3EzgIJyWSoXMu3eigd9
	dpucXYx4VDHEBLFf9xML72nlhIfumuIUsk7c8KpDUeQHdxTFkD1H8MhxPk9vZ+oB2M0VTni2Tc4
	4mnJKkvlxyC9L68rq2K8Fe5L96FcQP4T7geVBwBlK/Bq8Nlj+AxHCqOiVxp7qcUqEpetNeMbqdZ
	Keffa5SELwzhfOrZY+vZjAzh4TqVesoFnZjMcwL+3c9lQ/IfNis745bTiFFqbo1XYI8KjO0Xfw6
	IVywBHxyl11KPxBoQ1jsqSXKBqxaUIFYfDu+Nr4xVfup+sM7hcDuMKjhzdVY8COxXnIIZVngPro
	vG2QRH7g2JV9jlsa0bzuYptNKAUcdJzJlv7mZK5HxCAMBNAveCK6Qi+f1ZePd6rvhJisu75q5Jr
	WP5P2eFOFChfaNS0PZ7ZBJO6rUxgP7lu95ZgqdcqqV4BzqOH9NFmatVImD0MHFUfUd1gRhZej
X-Received: by 2002:a05:7300:2d07:b0:38d:1698:8bd7 with SMTP id 5a478bee46e88-38d16989053mr23704596eec.23.1798470809852;
        Mon, 28 Dec 2026 07:13:29 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm52903357eec.25.2026.12.28.07.13.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 07:13:29 -0800 (PST)
Message-ID: <bc192b85-04aa-475d-9d9f-6f76f332e647@kernel.dk>
Date: Mon, 28 Dec 2026 08:13:28 -0700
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
From: Jens Axboe <axboe@kernel.dk>
Subject: Re: [GIT PULL] io_uring updates for 7.5
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: torvalds@linux-foundation.org, io-uring@vger.kernel.org
References: <b0cb0386-6583-416f-be1b-48bf870cdece@kernel.dk>
 <f5ad8e7e-d0e4-40b4-8641-89937bb49fca@gmail.com>
 <59a42eeb-bfc8-4650-be01-ae4fbdc7c286@kernel.dk>
 <e4a8b271-22aa-44fb-bee9-91142847a214@gmail.com>
 <9acbf5bb-520d-49e0-878d-010e4a5ced16@kernel.dk>
 <2c859296-7591-4c89-93db-c07a0d4008d0@gmail.com>
Content-Language: en-US
In-Reply-To: <2c859296-7591-4c89-93db-c07a0d4008d0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Mon, Dec 28, 2026 at 4:21?AM Pavel Begunkov <asml.silence@gmail.com> wrote:
>
> On 12/22/26 18:01, Jens Axboe wrote:
> > On 12/22/26 9:04 AM, Pavel Begunkov wrote:
> >> On 12/22/26 03:58, Jens Axboe wrote:
> >>> On 12/21/26 3:00 PM, Pavel Begunkov wrote:
> >>>> On 12/21/26 20:41, Jens Axboe wrote:
> >> ...
> >>>>> - zcrx fixes: reclaim returned fallback buffers before failing with
> >>>>>      -ENOMEM, and check the DMA address alignment of large rx buffers.
> >>>>
> >>>> I don't know what went wrong here, but this pull request contains at
> >>>> least two commits that were not signed by the designated "maintainer",
> >>>> change user visible behaviour and/or user api, and were explicitly
> >>>> flagged as something that should be improved first. It's also
> >>>> concerning that a fixes tag for one of the mentioned patches was
> >>>> altered to nonsense, which tells me that it wasn't given proper
> >>>> consideration. I believe it's not the right approach to hastily change
> >>>> uapi, which right after will need to be worked around.
> >>>
> >>> It's not hastily, but when it's production issues and a vetted fix, then
> >>> it goes in. We can't keep waiting weeks on responses and fixes. If you
> >>
> >> There are many production issues, not all of them require a kernel
> >> change. What concerns me is changing user exposed behaviour without
> >> properly assessing what the issue actually is and whether there is
> >> already a solution. The zcrx patch in question is not a fix. It's an
> >> attempt to improve performance for a use case the interface has never
> >> been created for ("zero copy" is in the name), while there is already
> >> a way to deal with it. Merging changes bypassig the maintainer that
> >> will tie hands for optimisations for the main path is what I object.
> >
> > Then be a bit more responsive in dealing with some of these, if I don't
> > pick them they often just get lost on the floor seemingly. Like I said
>
> The normal way would sending a ping, or letting reply when Juanlu
> reminded instead of merging after 4 minutes, and even then it was
> communicated clearly after. And all urgent fixes were attended in
> either case, it's not a timing issue.

???

The patch was posted 11/23, nothing happens until it gets a ping 2 weeks
later. I then take a look, ensure the Fixes tag is there, and get it
merged.

I have a finite amount of time to care for mainline, I use it when I
can. Whether it's a timing issue or not to you has little relevance to
time on my side.

> > in my original reply, just send a patch against the current tree with
> > reasoning. It's merge window time, wanted to ensure it wasn't lost.
> This approach of patching in a rush during the merge window instead
> of designing well only creates issues, bugs and friction. Please,
> consider cooperating instead of merging code that other people are
> responsible for.

There's no merge window conflicts here, all that matters is 7.5 release
timing which is obviously a long time away at this point.

Not going to keep debating this. If you want to fix something, send a
patch, simple as that.

-- 
Jens Axboe

