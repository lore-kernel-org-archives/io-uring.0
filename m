Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796012316;
	b=oL3Ohl4ngfQTAm1HCTqlCffeZkulXi66/9cTDaBPumEcCztDENXaCMEk6Gqo8gAfTbtE
	 f/9Uu6PudwEG31BPzXLAUOcdxxOMZtytg27kpDwTqg928+mFuiVfVAgusBloGr0SoLvG1
	 sDorSTqJmAsBo/uXJnnwEqu/jLjMRAAqEY+WSaJvvhvMeRDVaDb+gccwbB6lfSi+Kv0HQ
	 A+PyDaexFw+RDUWEWnc3LnRgIta0pMYm7sSAI1jYaF47wc/4o4MHoeb3LI23LzyaO82Ew
	 8cq5ozMJENZi218rcS5Mtl1ihoFkBN6cylvPzkY/71XZeQXJ+nfur32upgL3Q9Oj4og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
	b=gJ6LFl3Sm5yXXVQ22VDmBOjjW7h+wabSdgFZzDOo4X0gUXHQHbcJztQrJy1lalNA8T83
	 pUCSaoAHi01idNdeHxRRmJwitTEn0lNWejOETShrvpuYsyrFrK39LaWWrrdgGWgZm4rJT
	 Huno6G7ovz8Z8/VTxrEm0Ml27spSqnHKhUFznidPjBZVWyjYkf/WbS1cQJI+YuT5ho67S
	 9E0z9A+osZazNTR8Va46OtBKvvr6RrN+Ehu+3U7ZeBCUQMjed9XLShTCRHb2etd9gkAWw
	 5oREJwF/9LH64iQBziY45J2/IfjKzXbZOaccUja7y2HhCSutRae+RRP7SAAGCAJgnQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJjMSRGA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75527606A329
	for <io-uring@vger.kernel.org>; Mon, 30 Nov 2026 04:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75527606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJjMSRGA
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bab10844b5so12476109a12.1
        for <io-uring@vger.kernel.org>; Sun, 29 Nov 2026 20:18:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796012315; cv=none;
        d=google.com; s=arc-20260327;
        b=r1z83ceDM0OZfzDoPplAuh6INczawnlrdvCtr1NCoLvIvxX0kw8UeAe4f0QVgEViB7
         gIrtdBi7IcM7X4qVFfuA6BeK9IYrs7x4kg/MAzFs+H+9cQrmpXnplx0e6OuaNZtFSNox
         J/jHxDwDr4KK6ZCrwV6s1hMHGhzFhg7Qx3weGzZSUZeKI+IreiC/e4b0sDHbnMUtG+rO
         u1Plk//Gduw7dmn48cIMI8DhvTe6/2ZYNGEQwbqsFT7cxX/B/DO6pQ27EzbJms415aEX
         29Jf/93mKnucelDr725CO6pOmOoDrehDI8whFL4HQVmzyC5UdjrlPtfeeXXOeIKTbWGP
         IlyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        fh=J/xnCgjbYlH9/au+hqC6G4oWFODmF9ddS9kbUQD0izo=;
        b=hQmWx0V5ilgFHMm6HxJEhQ+ZWOE/qVzxQxJ92Xhh6kArwvS6fw5xdkarOnhkGLonvJ
         6D4OTs8YTjfuJIMOIBwRLjTQ4to6C7pr9yhduGHzj7x6a62XpQnuBmmPWePTO7x/2ruR
         G9onI8MDqHRA0UT98nLgyTgovghmyIhFzN85juSXYO+r4gWKI7/0Ec1F1TSDI6iSJDr0
         Twq2Y5Qtq/SJBT6yJWZUIXIz6u0K39N4TRvrQYBXbHnQbiM2QdPS5f3SS7WqTfd1c5ey
         6fwAMpNYZy9D6ObNznINJ9v3c+65nzWcE1Eztlfg16VdKlnOfUGUBYOOTsmBqDeXULpa
         ugrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796012315; x=1796617115; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        b=HJjMSRGAchwlHoQ+9FWmYCyxA8nOCYQ0TEVngor7h2J40EIz9zMPFdVUlIeATAdWT1
         pXFMlZWdxLJ1pNKYfOmR7TeIfusXsJErWSiSXVZQOVajSg6MyhEbZoZyo1mYuQd4GCXE
         d32rHAwxMmX3PXpw0sA+YqK1TiCKyJFCZzzu0FdbuL+M80s6I9Atccq1A2EUVNop5hWs
         ffwSoI6Y0BqAykxwVg5HxmrxSZnVbV7gYZs+dNAfw3ppREjUKljqKrKdm4WERSzcLF6I
         EFlVpdZNTEKudil/7k6Eq7oj3jYFcqPqd/s1kEYFNGJPrWxlUarJeuJhY2HD2lphTgi5
         uBTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012315; x=1796617115;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        b=1NtAy4K9ac6xON72U/WyMT0DsFoZD7NB0VZI3n/rKVAMUWXnt5OfVCQL4RjdNZcwrO
         vIJsoIYXgGjtTeRZOghDD2bjnOFA09bPvVl9eT0XsC8aM/LRH8CTcIHRk1C2ZFYf5BB/
         lnBk+gYdGkqDRoV47G4tsVJzBxY6hAzMhE0liPB9cI4S9mHkYIquQGVMgcdTtz3VSYvZ
         iYqpXICiyBiRxZSYNdrcq46SNAqcg+PCF16uFPE5sFOa4TrExXieVVa+3NRAN2Qvirng
         O/41iO9imN6vLtnnH/OCySW+pwoMo3OKkZQEEw5+Wc9W+nLo9b6dqfZJDD1sej9lRbCE
         ydkg==
X-Forwarded-Encrypted: i=1; AL+hErEUQDe+HC13TSmOe0CXdt0TOD8e8mztF7Jao/m5rYWqN/F9EHl+B1A04El4xDFIuI8qUivPOuJcSA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+8dPxvbpgmQIymeY8L7EQu8vYgGEuhrj2xaBNT0LEZqqLAr2u4
	u32Q9Fe/2EVgT32bENAxS06CdllhZrRs4Rxdmup7sN2jAOWe8svXftN5U1tBtgdS8TEAQDG9I4H
	1rSLdweubEvffokyV2pLJBRziMiLGPA==
X-Gm-Gg: AZFdTZfLFN03n8YFkcwtTv2yRuQY/w+gXKaeCLre30RCAcU6T5Q73FkD0sjkBO/tQj8
	1jU58W5vXQRDCHbbWWCJ2SSUIxwHLlyIlASYqY1GnkbdkIoFzX+YB86uVWkyfjp6z4CjkNMC1fy
	zbTmaqN5/ujaqZAuhbSeZl2gIXo4hSisEu719EJOir5rLplmwAJ3bVP78TylJUFhkSYOWxMP29P
	mc+ZLo5wgCQ7rDk0YRAwOc0n5cobgFSHtHaR9ORDWmUsv4AUaqYM696oUQK9zAATGAYxlutTTgV
	3j/9tGQFb8w5ffUbm7IL5fa6G4QVDm9LYdcT9saY5zkGVPOcQp7s+zs/HYF6EisJgpfar3OUDIj
	X7QKaXsmlYSpHlgTA7lD+GLuJAHkyg++WIiv1+y22A2kAMWkG2YqRTV3ZIo36kc1pmue0GkiSKs
	qMMqHe5mEySgfd+s2Mo+avyzHnxsdnOMP43qFNP3yY4v0qpI+g4JXzaQdY7j29M53xbBGT
X-Received: by 2002:a05:6402:c88e:20b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bb20b842c4mr8674367a12.5.1796012314542; Sun, 29 Nov 2026
 20:18:34 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261125105614epcas5p4386cb5bb9966904c9ac38382eb6c753c@epcas5p4.samsung.com>
 <20261125105516.2160670-1-anuj20.g@samsung.com>
In-Reply-To: <20261125105516.2160670-1-anuj20.g@samsung.com>
From: Anuj gupta <anuj1072538@gmail.com>
Date: Mon, 30 Nov 2026 09:47:57 +0530
X-Gm-Features: Aa3M54r5nqdgBg54YVIfrF2TakjI8gV7VDikd5hYi2sGXDT3JlecKKyglnXmQBY
Message-ID: <CACzX3AvhUYZ_QbrCsP94HnZikSCZ0Tyh82WB_DZ+tnOSNLipzw@mail.gmail.com>
Subject: Re: [LSF/MM/BPF TOPIC] io_uring dmabuf storage I/O: next steps
To: lsf-pc@lists.linux-foundation.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	linux-nvme@lists.infradead.org, io-uring@vger.kernel.org
Cc: anuj20.g@samsung.com, axboe@kernel.dk, joshi.k@samsung.com, mkp@kernel.org, 
	brauner@kernel.org, jack@suse.cz, viro@zeniv.linux.org.uk, hch@infradead.org, 
	nj.shetty@samsung.com, asml.silence@gmail.com, tushar.gohad@intel.com
Content-Type: text/plain; charset="UTF-8"

+Cc Tushar Gohad
