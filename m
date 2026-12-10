Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912966;
	b=MSElgtItCvboGSzv3C4o8Q2jwSDIS9QU4vLGowDZrobFt03dPwOnYzs6c+tlbRlH+9mO
	 yw9JD3XYUMDZKX0IleK+kUXwqTAiMZLe+PI4FlP+fsRRBddqukx0wbPBtBa2yHg2HDzPp
	 i0Gfyzq9QWax0eNm0+coHs4P0S6PZfPeWDMdztJEwjk1txBOoTpg4mXmZrbt+q9g+9Cvu
	 9k9AEiF23dXLgd+T5LrgBs+9eItQAdKg5J1C/km0ghY3IZfclOXXr0xtvCCGkiWsDFvQf
	 Y4gApSNSi+ckPH0XkTpLkfFYv5RIirJUwSCilEurNTOEOXkzuCdYFsaJd84WzpdajCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K34JaRU4CB+gwiFQaiXlsNjdZF18CwGVfFwgccf295s=;
	b=0tw6+yZW0Z36mkMsZMj9vtIYEA6XFpSPufOfnbjxrLr1Lfpi5mgbEwOyF/SFrHKJMh+n
	 pAhlc9GMdARWfogNCMclbxNoFl+1jleujcG2eZnPkmnS3be71QjQtwcFxbS0F5URFpwR6
	 /MLeTm6jUzNqIODc6c0ZoAfO+j3yQa9EHSOxBw+mzNx3lvUlHJCPkmzO5ynp/o9k/N2df
	 GpojQuotEBDgE2bVqsjGpfTOfb1mrQZXOO3plOUrDI6yB4ap6MLBgecrWfAcaVT2s4QIr
	 4jrORafwjEGmVBoKAC6DetsH+oicFmvyf29kxCXPbJjdzmGVKl8U51w4iBWpsOAyuJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kzCEOFRZ;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69761606A329
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 14:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69761606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kzCEOFRZ
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf160dso701208c88.1
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 06:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796912965; x=1797517765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K34JaRU4CB+gwiFQaiXlsNjdZF18CwGVfFwgccf295s=;
        b=kzCEOFRZwSDePvHtX8b2Rb/6qg2Ob2JyBmob0gBlf4ciQxhtvUXFeEv1HWDQHjtTiZ
         1OXwjwTiqyvXRP5hHNUfwEKXu+pDRA5uoRU8N/UeU+CMjeIIAHUtwZHrmHIqq1eI+Kid
         7+M0dXoFZHoAm4ZfWUlZ7/T2oBS08hnyVUFzvyc2bkDlrtVQ3sYfGlW9gh0341lby3FN
         p34DvnzS2CZnvGLOAr1/mEwH1qXX5kkXcP/fy/4RA+x7yWJsOuvWHx4JwcnAqGYAOUkU
         m6ZdVwRb1wCxkV/9NOZM1IvxUNbMAdFqPO7mTms3AsstNmwtlVvQk3t8Kl5ILjw7Wmg/
         lJTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912965; x=1797517765;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K34JaRU4CB+gwiFQaiXlsNjdZF18CwGVfFwgccf295s=;
        b=QJO5ZuV3N1I0G5H/XvmpwpBGtz8lYUI4imBiPEtcUHJaqo/fCGWn3BR5D01nB++hx3
         Zmfv7W9u21pKCfmnuyNhoo2yaDTDkpL9ahQjrlkdDYN0r9FmYXK3xgmNcICZCFCZd1y1
         xXiHgET0TfE9ABP3GkSGz+0gd6Nikh78D6DvZkcgH8IPoUYySn3lKUDZOOiRoM361PoD
         Hr1HnZp2EfpARCgqnqDpXl+nBNT2L2Y0Rb7a8Hg2jYKWvmMuI69IodfyB39fpdZj6P+W
         XMLNRrUgNSogorEZJZw2nk6kyQF83rf4WX58H+qzL3gQYOAGvoSAEC19psPTXJj/n8+G
         3t8Q==
X-Forwarded-Encrypted: i=1; AL+hErH6LhqXn5tlQlODRdCdNLAiN4LGhd6NyGvGVaGOSR6U544HnFEZlHqp94rvXiDeRpKjkAhf+FTNlg==@vger.kernel.org
X-Gm-Message-State: APuU4Z84PvFyf73XNKeTMvjZRMmN6unIiJNwF1/JOxAyL5gDlXzRCzda
	so5UCNqGNyOHWY9tbr9+SONe0GmfrgV9kHVHctY80Q6P7rk1rSbxR3QM2cpf7vhAPtE=
X-Gm-Gg: AZFdTZdoZp1YeatEdrq9dsi0n1tBvHiuZpimlGyLfiDfbZIyC4d3yfNd6sDd/VLzw5q
	Xv3Ca1zXeULvhb1YEJatlpZFprYnch3f9IkImf+vwJ9GelwMNcBVgM+54G8ZxPW6nj9tdu8lrgZ
	7FMK1fh8n76D55RE3EUwVj+QI9Eg0GIVBC1vAbolPzRW0CGY40A5SIgMZBnc7BxUF6EEnWw2D2l
	Uq4WxqnrF0RLropVQCgrInXwarMhzjyeigdVCeInmH9LNS8nChZ4u9YnCCGM2F5lFcRxbrLZ0az
	uApeemHX0PDuRgJWd9CE3OukO1LEbyIUum8ihj5Uhz2NbwDef7Gs/ATb1T4niVcBLB3dUeqHfUc
	rnYkRH4fzSdGZX0eRSMyBEdlXMldPqpBoMWdZMsLIM/EQF3+FHutH1PiT/QG8D+7kMg+do0LTCT
	tPPhJOe54WyTF71rzHEpz2UVA8E4zQpvf7IXS2SxtFvfmYuSHr9wOF8usrSDGW/MIA4SUBmpYbp
	lHEUfeCG4zg7+M/8PwKyVqB116VaDzsv5qKBdjhmxqtDWZwUXVydawY8+MBLSu/JckdIMTONzzk
	DCgwtFxi0/byQrK9SvtxJcd8Ywya1b4I6bUwATVGbsD4tIfEh95bC1NNHa3bcWcHwEm+xzDblPk
	Ptg2sDc7Qb7i9ptc6qze1rsygv456q7EIxIBW0FCRQLxJfpIH2Q==
X-Received: by 2002:a05:701b:2401:b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1b5fe866202mr6029186c88.32.1796912965362;
        Thu, 10 Dec 2026 06:29:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe684a79sm17664261c88.9.2026.12.10.06.29.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:29:24 -0800 (PST)
Message-ID: <174c5bab-99a8-4577-ae1e-8fef3fafbf95@kernel.dk>
Date: Thu, 10 Dec 2026 07:29:23 -0700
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
Subject: Re: [PATCH 6.18.y 0/2] io_uring fixes for 6.18-stable
To: Greg KH <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, io-uring@vger.kernel.org
References: <20261210135042.1301374-1-axboe@kernel.dk>
 <2026121002-tutu-thud-748c@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121002-tutu-thud-748c@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 7:26 AM, Greg KH wrote:
> On Thu, Dec 10, 2026 at 01:50:40PM +0000, Jens Axboe wrote:
>> Hi Greg,
>>
>> Here are 2 io_uring patches for 6.18-stable. Patch 2 is the fix. It
>> went to Linus in for-7.4/io_uring-20261021, merge commit fa899d500a0e
>> ("Merge tag 'for-7.4/io_uring-20261021' of
>> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"). It has a
>> Fixes tag but no stable tag, so it was not picked up on its own. Patch 1
>> is a cleanup the fix needs in order to apply. It went in
>> for-6.19/io_uring-20251201, merge commit 0abcfd8983e3 ("Merge tag
>> 'for-6.19/io_uring-20251201' of
>> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").
>>
>> The series applies on top of v6.18.67 plus queue-6.18 at stable-queue
>> commit e962a576858c. It also applies to v6.18.67 alone.
> 
> This, and the 7.3 patches, now snuck into the latest round of -rc
> releases, thanks!

Thanks Greg!

-- 
Jens Axboe

