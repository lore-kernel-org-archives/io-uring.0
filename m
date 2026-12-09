Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849577;
	b=sM2YYBbr9b4F+klFX5DeZI4mXbW/jvWkzrfOAy91iG7fItx7HI3OJ41NSIHfqfQ6nhM3
	 ig4F3UvYC8xJVQ7L1VvqLnmaQ2h6RuNWERuxszaX7yROxvOyEoRGBjKFucH14W8FUpShH
	 RlwjmKGedUruo8SSwORRk6/AIR5GLL3AyPDypXULsOGfCbmq5XiwdICR9YFcXZ0xO/FLe
	 62rk5ShGKxUub6RBfZ9oUYwtD+eEa9l5Rk/Yu6dQ9FDWDPb4taIchjkwE+PoZgVbmK12X
	 oihC5VVXKzq/7dL3LXWhgxKztukuXBXsfpAwNG6lWtD2rLLtnbznNZaF28U7v8jOYvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
	b=lyFjuPLYQ9K97Ljm9P/wIMOrXwek767On40I4zCgLROOx2hak3Y/becbZ7NNin5QYcIX
	 P43jb3n/meNj506IFbZJBDj9Ql484G+YkWN8aOi09ovKqBl2/ocHAfIGdP62fmnYs23AK
	 2aBXdVMgXnFsv58xXyYsIVn9irPvuKsoe4u9B0Kc9+8Ydsb6uDZwyk6Cl5PZKbFF2t1wl
	 rE4RzGl9dfvCF4F+ncVC1whDS9bn5Uqv8jJQk5sDyrw00lI43C8AhBD8MmcOFJ/6DURdP
	 3A8mYtI0B22NAe33dgF6KnI5vwAb2xnkIfpFQzhRhU5/kdhjg1Kp2tLd8pFJ6hHhloA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0026E606A68B
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 20:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0026E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9905d61449cso398800241.0
        for <io-uring@vger.kernel.org>; Wed, 09 Dec 2026 12:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849576; x=1797454376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=ei6VN6teZqQzEGmRL21VlQjZT6EM8MswN1/YwmurYP2U8+xR8qDFKzftrZngAcVvmI
         3tnvLkCKKdY+aAI0vUg6+ojzdvGpjwROzQDQ4vtPhP2n+Qv5+5a8q+ek/jKragwDvgSj
         8nOrPVe00+7p9cC9wCI4mRhd1LNrKo377ncVOmEK5i3XoNb59j1svtqzFyAYlydDMoj3
         smek+KCDGqrUYvPFhrUeqR5BwY6bAqMCMLEB/Xxhskha0OKbVjcUs5biZ6RDUko4PpUR
         apNnWpRPsubXzXiuZbW1QpN0OgphzevUB3fVLjuvC5bI77qlyB7qoJvlhhHoaYViUPYO
         Aovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849576; x=1797454376;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=2ofb5QatCUOLpKvM0Fllp+0SATuKctrsNEnzADZ3ZM/MtA8LMO9mjSlBSkZj1azb2d
         j0mRub0/JcCaF/7Tp9DpW2zHmtNFV6eEmx8mB13Mrl5x+7tm6SQpzCJrF2uHn6z7zTdg
         tTFQXraU378COD12DTWL1WoVoMiPA+i8nu9lLSAdnNCrnvBD1c9Be4AvW+Yuv50G4ktA
         QNXFJUDnrCDsB4upaKh2isfLOtq7ib+XP3nGhLWqW3KPGXcH47qTuzFeMN2W+QPpI/Pc
         ILnqBMFTlJVMtuxFpaCeeknS3D0rtdmC51DmRzWewMS+QpTesdTeO+lZgWnRB21a+5Rp
         yxjQ==
X-Forwarded-Encrypted: i=1; AL+hErH0bqQq5D6L8L6o0LGwbcIETunlUg9oxdRfGHHDms/6/MnKKApua1s8KQQkrApNrFF8mqnS2/VxkA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpKW6WGSUZwEWzEZVs0bsKEf5oOtUl+1uvsBCuy0ucCV2AKcTC
	yfYTWL0fxBMV/hteqLI6aeGfEeAuYdn7J+pH/R1/redUCi4F7mLwYAHH
X-Gm-Gg: AZFdTZd95AB9wyi0GdBPfwvUxjBCXgASaOhUKZx3F+xh/y8kU7WU4DZKsZHTCOzR4Z7
	VU27L4zdtydadoiuRlyGC0P05fu9ePX7YxPtpHiGwc5Woh9HftJLWX3E6ITkBChiN+W4sNd2KlQ
	2Ts2fKkumr3wIArFmV2CbwpzOZJiMCphFg7/80gOIzsB28UtVK7dzW76Cg3woavWeeU7nm50NBv
	RCrKPNPMRrge/6SJAzi0PT7KNXXFE6i3yphzMydqTaBw739pFLipOBNZkODFVWwEalr12crHfHh
	+U4d2+EWgZDisR1Ah/lT4SsJX0NsGPqPREqR8Wf/Ia0rCGAx2xRqHP/Pc6b3jr44ogmdi+eOQ54
	ukAH4jmHZC/W9vS9KkZ+nIt7YA7aB3mPNDG3baZz41+vNd9J2dUtF2R3EOVZDsRS6z8nNXzVZ7N
	GfTH3WKhOjAofUPbdxKcN1HVso49Hh5BDo73NOoRxf6ZQBtcbH41ryQQIgEEYX+AvG8bnsDHcoF
	uOtxcs6OINKfGEIXmMqnNMhwWpboslUti3gq1kLxgodIgMhfi4Aq2xZp7L/RvoZnd7+DokS1C0/
	Jbv59kzgLols4vBf0tNsppFNJYWDj6aDGUv1RuFlq8R9uijzmxg64j4G3sYXTXkD1JSXZyisx/W
	y/FOyO86JXJPzHwe+d95H11vzc3zDctFHQQ==
X-Received: by 2002:a05:6102:390a:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db48f7e0e3mr1788188137.27.1796849575691;
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm1290768137.7.2026.12.09.12.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:52:52 -0800
Message-Id: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
Cc: <akpm@linux-foundation.org>, <viro@zeniv.linux.org.uk>, <arnd@arndb.de>,
 <seanjc@google.com>, <pbonzini@redhat.com>, <jmattson@google.com>,
 <axboe@kernel.dk>, <chleroy@kernel.org>, <david.laight.linux@gmail.com>,
 <david@kernel.org>, <chris@zankel.net>, <jcmvbkbc@gmail.com>,
 <dinguyen@kernel.org>, <schuster.simon@siemens-energy.com>,
 <dsterba@suse.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <kpsingh@kernel.org>,
 <matt@bobrowski.net>, <peterz@infradead.org>, <mingo@redhat.com>,
 <acme@kernel.org>, <namhyung@kernel.org>, <rostedt@goodmis.org>,
 <mhiramat@kernel.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <io-uring@vger.kernel.org>, <stable@vger.kernel.org>,
 <martin.lau@kernel.org>, <yonghong.song@linux.dev>, <mason@kernel.org>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, <bot+bpf-ci@kernel.org>
In-Reply-To: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org> <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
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

On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> wrote:
> Thanks, yeah this is a good catch. I'm not sure if changing the return
> value in this edge case is a genuine problem, but I'll add `size == 0`
> checks (two of them) in v4 anyway, unless someone tells me not to.

Pls stop acting over every bot comment :(
-EFAULT is fine.
