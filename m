Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529823;
	b=hsePte06eGM2+ZMd5FqGYCCmkWfD4XQ6p4VofSoxNuKaNL5DW4ci9VOzLkMyXjrcmDGp
	 FA6YoHW09w01khm+Do4WaafzeELnY9321E6iZT3oUtnnbQzqaFiFshhcyE8J9koTAkrZM
	 JFtspg7L9GdAXdJTx9/r42LoTFUKGFdpd6rITdodCO3H4h2hMVoftpf0nh5F1xY2zq/Ka
	 laj1CkVoktokp+cLyogAKZ+vz8n3aIeg/ihia3I5klwO1xwp+4hRrbDfkC68nvYbdsObc
	 x7FsCaZv7W95kUiD644qyU2VqJhhsDhUptOVgbu6gvPZsU7kf4EdWUbh19F/TKCFWTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RrtLuZ6BDHVzQktfjatattjqPjngt+5bnyuCCfGGTXc=;
	b=EPprHoLSVL7wfNvmrMlQ0gEBGdIBGGzPcD1/9wZd8bU7eBt8ngLWukXLKFntsmBlplOU
	 HWF6nyuyCYNpnhmRRWmcojge28P5kUGclZ2uq69T14N6vT3FPlklYPLeZOiZmmo4hdz/j
	 SYjtKWNJUdpariHM4yKxu2nbZ7Cum2VB65OjoOMDintrkbM4hE1DojcxroBh7RowiQWKy
	 FB/62QNmp/qa13mwAq6Uafg+YIRTgXVMEOJMheoWG5X9c6iBx+27d/51cA1kZEwqbrXZ0
	 4KDy1zplQzZt0ZT+LeYIzFYG+9RoK4AplICQ6jiMPLGRAJ63RBwbwLdKKVi7MybXZYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4LPDWuI;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AF1606A32E
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 17:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AF1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4LPDWuI
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso10089265e9.0
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 09:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529821; x=1798134621; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RrtLuZ6BDHVzQktfjatattjqPjngt+5bnyuCCfGGTXc=;
        b=E4LPDWuIiCJ04udW/pCLDp+t2cr4PNd/BFSy+PZ5yo1E8kTJKx9yOLpLw8xA+ISWjr
         PUmXK4+Earwj4O+RP4UXtz4U8sBcP1RCOc/W0Sw3bp6d83ikAE6Ue5uGapR+2clxv73m
         jZpFwH2VaXbKS+ZbpC2ryuzx9vQdEjmNzx2yfMVea0aNx7sHsuVe17HoA0iNiOLdkRNo
         FcqJ/9iBnbyvF/gczoNhFl8ZfYiCwuDNpizx6EZUkEiek68xxq24tVQfb+9ZPjDqOMUr
         h5fVs4qNt7jSIbfDwkTfJh2ypm6go9AH+zSUPH0z+L/h7Vh4L3mD0v8Mvz56RtgU2NMa
         bh6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529821; x=1798134621;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RrtLuZ6BDHVzQktfjatattjqPjngt+5bnyuCCfGGTXc=;
        b=sZrBFXYmQYYzfiy1RiiUX4l8TkMK+q5pBQgR4CQSot/G5tORR84T1XXK7t42XU+nQX
         UZqrJq0vlgexvD6ojQ05nztUYxb8Tu2pKM6aPkXvl/doa0Q5dUaCh9GK62wthU0Kgm4T
         nWowV7NNOyMeK0oZhpDgjt/7X7tz+MrIrzGhLw6NZfYGQUuX9A2D3C1aopuBZQybXdb1
         GoIJC1P5hSFs62kHtOYuS6H/ypcQIEfMNTJ2aOdiQnWHDC6p9u7Gdmy0Es0ukfgXMIu4
         PKAXU40Xabh31x0aYijwJtBy/Gb/Qk4W3Y6V4xfK/bbtWqhYk2tLK3KxEHhQvyUlvr+C
         UGcA==
X-Forwarded-Encrypted: i=1; AL+hErEnul1SB+AGEwksDuRpT7XZyVkFTKwmP4/oCJGQqDClZKvyzyWAvrNPT/K1gs3JT60wbLhTtUjwew==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/fZbjI4jyRa7iSh0nj0LH6MINkACTrcJz8W/92k6AaBHF/gua
	ULNasrOoG7MLqCp1+JHL2na5OpneV9zKrel7RkY1VjBaxt0MMdkYUy6P
X-Gm-Gg: AZFdTZd+zvpyHpc5nrjdanO7nnGgQ4rTte8epuUIUsu875SnZIKwpUfzatyOoHt3bcy
	CF5Wf7P2sh82W8j5iowE6u/hU4aZuj40Ow9sQUbYGRATJCz21t5LCR9u+4qkEXbB5dS1nnH1wFq
	rvnHjG62FXC4/EJ7dpeRUnQkB2vrtm0mXwomaANzqul1LeTfH9e/PjaUXXTiul/bouz7r9iVFMv
	QbhBr2dVMJ+jHmQqwhjjuZNtZiLsUNEGeXEbrguBVHlO/gyBhsC61swBGlKUc2rN50IAm4fIxKZ
	Nz95tIhhU82PGgaAwEhsPrDz0RLH7WyFiMKAoE/SnpdhNwXy0+25vCqxr4GcHr86jgi7+Z+CxUp
	WGhZG7KSikNmf2stXgzE+tZUAj1lpoh0xEmvIfvCmi4E6gSkNQ5ku+0FrZoSM9tMZPnrYv2KT9e
	RQtHc2w9d7jnrzNcPD54hg11D/TNKa02bOm4RRgtstyDLMFS7vqzGnd37o4IYvNSYuPk2ZUkFwQ
	K7RJ/2DD+ZYD4KYv6M03Snm/G7+eOEcPrC10EwZRkJBIN3HHcYVHXmToLBkSzd3wnoOyC0bZFtm
	wN8xalgvCnHDDtS9bvXQwt+cDWryAQE4IQQUVBFPxanNhat4zZy1MtqXuhtEL9vPk8+gkegwmsp
	XD7zmrIiAuhEQ6pg1rImH+1hJbTxh7Vf2YO6gti/rEkUlE4xB4tXPoUY=
X-Received: by 2002:a05:600c:4410:b0:4bb:7f4a:63eb with SMTP id 5b1f17b1804b1-4bd99002897mr62655385e9.9.1797529820925;
        Thu, 17 Dec 2026 09:50:20 -0800 (PST)
Received: from f (cst-prg-93-56.cust.vodafone.cz. [46.135.93.56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm9188024f8f.25.2026.12.17.09.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:50:20 -0800 (PST)
Date: Thu, 17 Dec 2026 18:50:11 +0100
From: Mateusz Guzik <mjguzik@gmail.com>
To: Jan Kara <jack@suse.cz>
Cc: Matteo Croce <technoboy85@gmail.com>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Ding Feng <dingf3ng@gmail.com>, Paul Eggert <eggert@cs.ucla.edu>, Jens Axboe <axboe@kernel.dk>, 
	Benjamin LaHaise <bcrl@kvack.org>, linux-aio@kvack.org, io-uring@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
Message-ID: <cqaoez6rlwqbt6emfcywzsclmpqker4a2l65b3c4ebpiklyov4@ibzosp5vg5ds>
References: <20261216165236.49641-1-technoboy85@gmail.com>
 <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>

On Thu, Dec 17, 2026 at 05:49:53PM +0100, Jan Kara wrote:
> On Wed 16-12-26 17:52:36, Matteo Croce wrote:
> > rw_verify_area() fails with -EINVAL any read or write where
> > pos + count would exceed LLONG_MAX, even when pos itself is valid.
> > Such a request should not fail: a read should return the bytes that
> > are there up to the maximum offset, or 0 at end of file, and a write
> > should write what fits and return a short count.
> > 
> > This breaks ordinary programs that read a file up to an end at or near
> > LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
> > the last block, where it should get a short read, and cat fails where
> > it should get end of file:
> > 
> >   $ truncate -s $((2**63 - 1)) hugefile
> >   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
> >   dd: error reading 'hugefile': Invalid argument
> >   1+0 records in
> >   1+0 records out
> >   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
> > 
> >   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
> >   cat: -: Invalid argument
> 
> Err, guys, is there a *real* usecase for this? It's hard to imagine some
> application just for fun accesses a file close to 2^64 boundary, has larger
> length and expects things to work... I understand that theoretically things
> should be working like what you write but IMHO it complicates the code for
> no practical benefit and only opens avenue for bugs where the shortening
> will surprise some other code in the kernel.
> 
> 								Honza

I think maintaing a list of things which are technically bugs but are
not considered an actual problem would be prudent, but I'm not sure if
anywhere in the repo specifically is the right place.
 
Perhaps somewhere under Documentation?

One another thing which immediately comes to mind is the fact that stat
et al can return an inconsistent result vs parallel chmod/chown etc.
