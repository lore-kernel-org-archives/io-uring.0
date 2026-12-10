Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796908824;
	b=R5IlElvxYvN0XJ041q8gdZoCcNzcAUNFk9duXtqGjL4k2S4B+RvkUh/fiJ9RCMptcK+J
	 WTzv9wXpg2N/H8hm2kUhEpG/TCpOzuym4lxSzVlPYQMK1isjr+xh+03W/gb3awwU1hjKJ
	 ogzgvm37fkC7CyUEX+AiZZGTXfN85YhL2u7sYKsilPzVtOYatdbBJVdRMQiFM7zRyCzfQ
	 /7HJz0VrDobrW1aB0HcRm5WFpqxB4nQxWl+0PbqhJCo0Knrk3mUYU95Rgq+Rb/0KY05o/
	 7aEWRMJpYucF+aYVDfZzL2ba18G0uUaLni6CpQutrecHb4VaDgqfbVJEe9vrVeFg++w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=a7FYgttjSvRoYNvibbvKcuq4MllgK4/yaOS0hKhTS4Q=;
	b=dClbVJ5cucSAHaRZuZ3zQSv/fcMwRbHiylmMDRdX6GKPCqrYSzfak3LBOy5CviYbhVQG
	 FPUuYfXqgmIP+ml7k8JCEzdeKcr/EOBLQaOGT/qGoeN87vICY+j6UvdV2yS2D8RKKusAf
	 SuW/64UkKOhj6ajX7YOn94mW65eHvZVUvgBHtLMYpiwoUM+3aotlH5PiA2OJTA8n2sEH+
	 wHqP8y+2rRkvvLcqQTdgqKYQyUZDlg9seI4kuk1gUkdn49IgMMHT7qE8zl+bRrXtIs9x8
	 1vj+Q8hvW6JhsF/tXipqlP0ef+sJd5VA6wWRzWd8VK10ZhNObQbkwS2kBDHI3F14grg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrV9doJ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBB5606A329
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 13:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBB5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrV9doJ3
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d28f75d62so84444966b.0
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 05:20:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796908822; cv=none;
        d=google.com; s=arc-20260327;
        b=HKJIEm1r851E2ib0YR+tbVNvi3b3YYvEFQRZjtsQIOZB/1K2XtNobp7duSgVTu7kVD
         fv5F/T3kXf6Kafb8BbmJ5wFSJs2sEktf8AxdOiWjd+cp7kOb5iKiRHQH9to4H8dXcjDb
         zUqV4WUcQpfUJy93iNfCK4JR2SQmO5VnrFdAXJmSaDM7x+fkCKK054bXAbUdFBTI7hrY
         5WAVTyDjO2mpwPM/x4Oqcy9sTPrrmqgrGY8IdrURr7YwHdkYm+cewrp/OQm/zv7KDv/b
         MEUYAn/V/OcIMCyGHJxDRwkMSxJgVfedudDtKJ/1P0XsLSHFuxgfupz/DqexjPXdiFPz
         WVqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a7FYgttjSvRoYNvibbvKcuq4MllgK4/yaOS0hKhTS4Q=;
        fh=m8PKtjuaPrVLk+rWZr1MKRT6lp0hfGPDkUOqnulEALo=;
        b=Tw58ls6svj6Q3bpPUGwtweF4Lfda9a1jFLapPVz2SqJtujbqyBE+DDFL/A2RZP+zQH
         uo9+A0nvnY4DC5y4D4wSxmEQlOnrXuwTYrMG6yyCa3Qpn8GKVeV/h630RBZ9imscJtx9
         h5Xhzt0vObRa8JQW4yWaBNnqnfg20XWhnAxsq7sXLA7tMe5xdwHXWaeTjxzBzkoF285L
         cioyuSWO/TpzsUdvdHo26D0MAhn/5HMwrgrHmTfoT/Xjsa5z9/sCLaeUV+qgi1ky6pY3
         Cy2lltJ3xW4KVKHas6ozjhMOK+0Rni273xxXOl1Z/E7clYY6h6tAnQhOvKhaGBQ76QtS
         qctA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908822; x=1797513622; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7FYgttjSvRoYNvibbvKcuq4MllgK4/yaOS0hKhTS4Q=;
        b=qrV9doJ3G+5QT4oBreo4BTA5LhxhJt1SMj2aCxWOByqskKaAcBUQ5UUsQeUeKIvi41
         Gtwca4udXNu8X75jSxnmcv78D3mUSu6y+5IHFLv7dzf+1qd3E3kns0juTIcHzKv4VVQZ
         NB1b9EIr6A4nXObddgFLjdynBTDfu6hRIa+MjirTJBOeZhPMnQKibB64sQzo5uvVny52
         VVhvIFSYgB1/f5dW/RtPjKAMqhW7lLU8JqtA67JtuAhG1U8flt+9nBSKdSw4wRdPXFGt
         lbiRRXW+qoc2c2oOIBNDhqlVIaVihgGrSR2xCbWomd0sGgkHAb9pRwEcbiCcUKDJd7UE
         Bxjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908822; x=1797513622;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a7FYgttjSvRoYNvibbvKcuq4MllgK4/yaOS0hKhTS4Q=;
        b=hi+QYI4MeZzA4PZh9HSB589/ECSqPCuonVmbsqL9lFw5/2CHPVM5NUfXje9e5RAKwj
         ChPYex27iQbR98txceAXvm9YR+JGLFm+2wD4hCW0CUas4DHhnKYrqG836/3cs4hGrsfw
         Nf7/GHuaaiA5MF8gu310zVHWfoivZKg6nbajFFtwxG6Ei9VBi2f67rNHXMUw4E+03GXw
         tzth0RT6iCrmSvwnNdwl6lmu5J05WzN1QnFbRzmT3qQKrsFs4KCvjWeFTGCILoqy6h2q
         Vr48QnQaZ8H3jGrp4Onm36tWgFHpk7Kay+zI2vt/KtPJ12qGR/6jI+L62LsZU3lC+ALy
         AQ6A==
X-Gm-Message-State: APuU4Z8tDAFzH14wF1H7NQcI8fVluGrWWiL004u5ctKJJKmb6NN+g4bn
	2r9G8vnm3lH112iehAldpptOsUjCACDQIMc4rKlLwDC25Um/dsada0rYjYkYDZ7YO9eyoOUAOQl
	LAFLjcuvgjKTa99Z/Juj0i/8iE68twio=
X-Gm-Gg: AZFdTZfD53uhOSHc2gPPTWXmxwumjM5xkda5Snl89UlWVjFtLkOpXUqJ9R9G9gCrJOX
	h4lIsQSSR/LDvG7x9ngWp5DXhQ+OzLWUGdHQLcWOpodKaYGQvFpUGS3gd93TFr2yD7iF3rjY5C0
	yriVzpKTUu4EcWufNZJJQhgZgZuP7TSs6YbN+noA1LKsYBvk3W6qAQqcUgcVyG4HF8v8rU0nD2A
	mMJaXDwVTNlBiXbR2pRKdUBEynMtPkt1A84nV91lzY4OrqXF9jo4Xk91fxfqMqir0Cb0LEVPTVS
	UXH0mPoN0Wfu1IS8/dH389aFoWIjQXHPsoOdBEc7q5MFq8VRWFk24DA8Uzx87GVqvJ7iBMZb/C5
	fcdhGopJoE6SVYPkxe7XW7I2nD0+eeaIOequMvhVoM3KfhvKacps0TzJyfZQ=
X-Received: by 2002:a17:906:b355:b0:c4d:18e2:e66c with SMTP id
 a640c23a62f3a-c5596459883mr320643166b.18.1796908821987; Thu, 10 Dec 2026
 05:20:21 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208141559.4153-1-silwhat96@gmail.com> <71a05c35-5542-4d03-a709-29f92607abe1@kernel.dk>
In-Reply-To: <71a05c35-5542-4d03-a709-29f92607abe1@kernel.dk>
From: Silviu Daniel <silwhat96@gmail.com>
Date: Thu, 10 Dec 2026 15:20:10 +0200
X-Gm-Features: Aa3M54pytKvn7Z9S0GJqGBpg9QZCH9aKZPezdRkciQeVxA5histU9HK5Ctzc7YI
Message-ID: <CAFq9xwXN8byd=sENKeuGwAqPQCjdPXED3V7EKbEO+NKNKA1LLQ@mail.gmail.com>
Subject: Re: io_uring/sqpoll: busy SQPOLL thread never reports an RCU Tasks
 QS, stalling RCU Tasks grace periods
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org, rcu@vger.kernel.org, paulmck@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, 
	josh@joshtriplett.org, boqun@kernel.org, urezki@gmail.com, 
	rostedt@goodmis.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Applied on top of v7.4-rc6, same box and reproducer as before.

Without the patch: rcu_tasks stall with iou-sqp as the only holdout, nvcsw 0/0.

With the patch: no rcu_tasks stall over 300 s, bpftrace attaches and
exits in ~4 s. The SQPOLL thread still runs at 100% on CPU 31 with 0
voluntary context switches, as expected. No throughput regression seen
in this (rough) fio test.

This seems to be the correct solution, as expected.
