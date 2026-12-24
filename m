Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126682;
	b=tk7HtKqOjQi/puuefbsY+KO6ZqP/9RN3SIc6PfVJjjbW9XxcoquTTJUd7T4eKccchyVv
	 doC5boMV71Ip2ld02pqBA/XsX31nFCKJ9dBRETABKvIvwov5y0rPAuWuXlMqlYCusNiZg
	 wvW9pvaEYYcuz0gtf5kFQimzDljksLQ1gjKQqBptlmfm+WzEJqVezxaKUE8pvv82fp8a1
	 OQJ9VVKbEpR2tHPbtde7ArEjaXbSd4ZRmmN6xQseI+X5kRxKoCBhI3hQ5vSyuzO+z+IQv
	 0PEzxiB6VSa8aGGNBTw4sQRr4+DpyjzPGNUnJ65MwMCGCMeWUZPlIRO+fP7zDqhIA7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=NsrpxTxlFj5SJmlDna2Z06fXkc40AujstmK7bxQap98=;
	b=ruxFa3qThLaLM5pT9syALLWVHY8bXxIaZWmYrGCKQrRWDSanG1ez4PB4kbwSIhN+R7d7
	 xHEEii6LYo6Zmj7T3X/pKhAbou+rJKbyfAY9D9f0Jp8opfZuM56nQ7nsnhy5rM7HZb8YG
	 3fu0lnEFjSyb4Eh+WfPbHWuBpB3uCFfSLQVWDvGhDWLJMvpX4w2JIvopCUk+PAddoPct/
	 f/gT8FiZU85g75lmet/s0Nrwe0eEThTBQjlApHM0KkpjBPXhHRLMsfh1HaChhEbCqTyZ2
	 ErdZz5d/xh5BVm8mBYFWuPa3kPE2t3ccuQogfkIyibvsHLH9GvkZ2RJxEwNOmbZiVsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="Pp8fS2u/";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7329B606A320
	for <io-uring@vger.kernel.org>; Thu, 24 Dec 2026 15:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7329B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Pp8fS2u/
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3709748eec.1
        for <io-uring@vger.kernel.org>; Thu, 24 Dec 2026 07:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798126680; x=1798731480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsrpxTxlFj5SJmlDna2Z06fXkc40AujstmK7bxQap98=;
        b=Pp8fS2u/yKOM3Ms0QCRkIqfjTjAs7o9S1kUq6W+bA3niHliUCnI7FSmsd+16ivaB5f
         hO2ggd6MD9HTgk5ovRZd2JR4evzw0U5pMbXSwHJkPUTezSx27Y/2hQ3rSmkd3zvlYYh+
         R0/zpOqovhA4dd86tPwShzrUaMbM1ytA4nbg6061j6UuZUHHyYqg0YSuddFvFKBuY8Vx
         5UcaoDmUvcTG/oDzmSajWELIEV2Mx06wXMctjIcAdvXe7MchPTKEP5c2hZU5NU/FIHdN
         D2RflusvME/bheK/Fjtez+UGm2d2bEaxMt9p/MLhehqCrvC0/XfI23nuKqJKWNSw2Ev/
         OYZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126680; x=1798731480;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsrpxTxlFj5SJmlDna2Z06fXkc40AujstmK7bxQap98=;
        b=Z/i1y4Bi2j/1zvX1wIXnb8LQ5YPvMGCvGyKjVC4eQCAh+5AorNCZa7vHUMWtRoV3ow
         XsGZI0vycdxiQ6Sphar7HkegFIRu602px8Hegjtb+4XozUInBLZTf4iQv56xVgLCUn3H
         UAEqVEz+xSCbq5DnnrF61pZbWLhKga0gdQ3C/10W9N/em+sVuoPH95G5Rx7jsI5r49iC
         2UYs4OFQuoGzgt0BbCVsawhjSNDxp8s6LffpVzRnu+Bx5xEluMS5ouZWg9RQTFuAvdyh
         xErP+NP9fYZejbvv+j6b38rIRV4nzxKcl3FHnpHeg4x0lYsDNsYFBxN3WTfjOzVv1AzR
         fAYw==
X-Gm-Message-State: AB4q+uF9TMwOwUry2KMZ5mPAsYVYbZcdmcfloEUtKjkcumKlIb7blgNQ
	G8Umbk6nUHnhUU22kFYMBWp6octCVzzszg1mzrn1IHKH11rpkDg38uWxEsVj3iDhz/U=
X-Gm-Gg: AZFdTZeyOjdc6Ia/VTjrP5O5HkYpmrOuxd7YV9WaBj1Q40MzVU67vVbrGsqsvW76QFY
	6U2MhsH/YgnuunbACbjBAhXO0TKPf6TDLHYgAGPjarZVW8DgEeRqLfYDlheKqwrnCME7py2D8so
	20Dbcwnr9rbFXrqRzGlCurCEZ9bbU2XqVDMW4/S5lY4URpZkc/JYvU8uZGcv7aAHew4k3/JDGkA
	MZUUWYz+CGWr2QkRNyvmz1tWNH52Cz7seBj4a2Q/ls0RXUCdFTZCbL5IqNfN7tUTZMJSIIywkMK
	Tk6RHSezsgBhvic3ebsSst61nJX3Mu6bbjOtLm/EPxlK2pGZVq99zwfzCsYdKVgWXVTnLT+DP9i
	eClZCiFr9+0kUsfozLy6OItHc2u1qPDHDgU3sx+P3EozB6gCdniAGbvPAeKw6L3nBdthwemupGc
	J7MJQhMWCeSYe8GCgGwiCXRCT7IZTfJ8jyRt1QiMaTsJWgxJZND47wMZQfzGEmvL2PoR10EyYXC
	bNc/LGdWuss20eIamcGhkTnODL3VOw5XoC/qDwnXYhdXQER3Btql1WXA6oJEtrwxiK9NqbOp6U8
	HdxYRem+OsQ3D0rtU784EwKxsVvup1e89M3+evi8/AcGBbkWcaJu2mual6ol/9da9d4OWGi4V7i
	tAuKzGxsjTN+LQsp76D51+5HRCrOTDPAKwG7WiR5LQONUNrwWiVe1/th2D71ILKRNpAvETTYf
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr14813650eec.14.1798126680312;
        Thu, 24 Dec 2026 07:38:00 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm49752770c88.13.2026.12.24.07.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:37:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179807563564.84257.4255806979003968176@mail.gmail.com>
References: <179807563564.84257.4255806979003968176@mail.gmail.com>
Subject: Re: [PATCH v2] io_uring: defer request file release for task
 completions
Message-Id: <179812667938.142867.4495705420720438585.b4-ty@b4>
Date: Thu, 24 Dec 2026 08:37:59 -0700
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

On Thu, 24 Dec 2026 09:27:15 +0800, Ruofan Zhu wrote:
> __io_submit_flush_completions() holds ctx->uring_lock and calls
> io_req_put_file(req, true), which can invoke __fput_sync() and block in
> a file's ->release while still holding uring_lock.  For FUSE with
> writeback cache, fuse_release() waits for writeback and the FUSE daemon
> needs uring_lock to process the ring, creating an ABBA deadlock.
> 
> Keep the synchronous release for SQPOLL, where deferred task work would
> delay the release until after the completion is visible to userspace.
> For task submitters use deferred fput in the completion flush paths so
> ->release runs after uring_lock is dropped.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring: defer request file release for task completions
      commit: d8d90e5c1d36b6f92921781642adf3e9986d152a

Best regards,
-- 
Jens Axboe



