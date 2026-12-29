Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580674;
	b=RhxhHtqoCViPqdk/F346k0OrPBWBE1PJ/wlpweb4/tMq77GYGgvAWW5quSN2oXqH8FFY
	 ezcPuCGMB3TJe3glAsVRv3N8lAtlHkTGrkm+31YTSUziqNVBhqd16GYe/vkzgY+fXbcpU
	 r+IjrgbE3YGIp+GYFU67WRmuWpTip8er41qEEmKqlVIW0lqZUWiNCzX06+pAK9GmWpkyz
	 qSo+87YnQV9YqX4cLjC9bYRNtEKffB7LlyMUsZuou/lIskdUlMr98QnYssD26nxLC5Xsn
	 kUxSaCvZiQByteffGz98gHrkw7OrTr6iiBhcKvl7pJtebAeVnN/tLd3W8N35Et5CYzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y3EviZE6KMCvFMEggB8JHRKTEMxym8pl8ZXZsMZF+OE=;
	b=Ltgu5bZVoJUH8mB7LU1rstSWIi+iHyudn1jPSn2eEnQkFA5CzIwsWTOibNhmEOkATS1U
	 +0Kj7vuW6F2LMVzq4nFxT0P68HnHfqUxsk6Dm9LPCpugI9FhLmzio2Dv9PpZDOnYd/vqo
	 AMIAE0nc6DpjzQk0VQ7vJVfQpSI9bHJ0IC5FWiGqU23dDZB/mC6KRcAf71OK5sGWZiRLA
	 wvXP2khNukuBmCpM/0HFdFGRBYNRnAk2x6euaDdsgBx76LV5huUef0u3v2uGbpx2pjDSO
	 pyNfU3pr/v0IQ4MGYmofeDkKrFYIMPxqVfM/eOOSkGTXeXyJvBpLzKRQvnb/Y7jsMgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eSYQf9Jw;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDEE606A335
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 21:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FDEE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eSYQf9Jw
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso6468719c88.1
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 13:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798580672; x=1799185472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y3EviZE6KMCvFMEggB8JHRKTEMxym8pl8ZXZsMZF+OE=;
        b=eSYQf9Jwpm77IAcYvOaYyukROXPsHLYwo3OkwtlPOatYu1ojtU6PjeEqkS2MoLNdvc
         oP+N/WvGDBvAksCjJfJGQ31vDZpA8xsOoZG1YkdDQrNS+/TMl4yIbz4IqkZoyXoUe5kr
         Gr43gX3IwrUG6hrjaWsxzPqvu6+zrF3CrsFDwn1hhFPEMarAHX8KlKrlCzh3HBOA2Y8o
         nWp1Ap3TxPbNoGaPCOz/uxF0AeVpyuEeyPdp++8le1XR3eEzVVijhe5k6C1fvI6xU0z+
         I3wQnN3V/H8BlZBrtDmJSQejnboe2NTwUMCECSw5R5SWov48SorbhC5ciShtnn3x2kyi
         MAcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580672; x=1799185472;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y3EviZE6KMCvFMEggB8JHRKTEMxym8pl8ZXZsMZF+OE=;
        b=vIuEL1Zk+obMYXgchl35+NFq6mS+HrN1+KG/dTA5tQ9kITuSv8b8GNovO7ny5apoxM
         LZ7un/wc1x/bDJt2TaXvtAxZjVtmH7dE9dnS0HoUWambvErnBdUQ1WmIa/Se8I3Nq/zm
         JGgSmLXeYeLIi7s1/DQ1pdJxG/qYO6JRWFjL+LUK8kpwCrs/h/cSUMAWApcMUr8i4Bmk
         T7wIELFs98TGL86gxX9c1bodqvSvKVQUeYw0j3xVD134RzFu+4wP7JSsKwcCjaNraz1f
         RSMFgNqdjqV+VG9NYmkqjzeBJhP9x/imLAHx0l25Ol3/eCZFbpegMY4377uX9LBVhzP4
         22jA==
X-Forwarded-Encrypted: i=1; AL+hErHWpV80mev+uqV+37a3wmPvsdpbMbQ2HEryM3SHj+IOa03iP8aLSSJCLMtxHLkjDwgkwwN4HOZX7A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBfLFYNfnf/z73ziOZzWrWo1lv9UCh/Dzf2FqCgNS7+CqbQHBG
	p7UeVbkdF3DcwQ35BqEU1vzZKxMHxNbT4MIHrJa7hqSTq562NREXuaHd91K1yGxm9Mc=
X-Gm-Gg: AZFdTZd9sazyl26i3YSEsvRjIo+MhLyD2i6UGauHvNJy/Z6ZCHoCZm4eN2U8mSlWBEk
	NKyHHmw/Z1hqLl6thX31EsLJVtDuMx9xa0WMpSo+V8NfJdQT7N1pBVdsUOb9pDO9TnIutgAPrtz
	94QwrSOrHkkV46tKGz+4KcWAhMfTyLtkyp3WEpIMk1JyPjHB4m5p18nsIdoVCfm/ShyO4Q+OcNt
	1ce9KMrFh3psBN4zZWbWE0jAEaLThp0YPFu4lsPsSYJKDKHz/KzwZs+D1kvbh4/tGyZnYv08/me
	5av2qi+L/vL5EGkI9YoKhhtMFgv8PpwuPf+09+gKU39SudHnPtsVu8htWCSaQrQwd6jrxilU5u2
	ca802yv1DnV0JPZeuEunq2MUhKI/Vp+pt/JwYg1zuqjujKu3lD5C97YhO8saTM3b1ygInzooQmi
	p+w4hUCFySHGCWKGjOKV3lIaDBzOrzdGfjIE014osmqZnhk42Ib8ZEJ84VGcxozUJIyIReYPpBW
	7LcsuwQYLxFOIOYhyRjTEnbZLm/u8GrMDYj7ZLigv5E7iLYjTidhwbRrPIknithZ23LTGY2UhUc
	XyW+nfQxBOnPGlXpP9/goWlpecEBePcB+ZuOA9yQb02tRg1Ryy6QyLJgcbjODZg3YQYqPgpmDAG
	g00jW1BYNEMspVoimHNyWsEiGIt9xOlx05ZbTLuS2ep01bnRC/8vY+8AkI6Tf+QethAp5ItmYig
	==
X-Received: by 2002:a05:701a:cb91:20b0:1bb:388e:31be with SMTP id a92af1059eb24-1c9b669b4dcmr23136929c88.7.1798580672231;
        Tue, 29 Dec 2026 13:44:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm90841462c88.12.2026.12.29.13.44.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 13:44:31 -0800 (PST)
Message-ID: <837d65eb-a93b-4a34-9d48-818909a496d6@kernel.dk>
Date: Tue, 29 Dec 2026 14:44:30 -0700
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
Subject: Re: [syzbot] [io-uring?] general protection fault in sock_from_file
 (2)
To: syzbot <syzbot+55a5a97d1dfcca64c9d9@syzkaller.appspotmail.com>,
 davem@davemloft.net, edumazet@kernel.org, horms@kernel.org,
 io-uring@vger.kernel.org, kuba@kernel.org, kuniyu@google.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 syzkaller-bugs@googlegroups.com, willemb@google.com
References: <6b3423bc.00b9346b.be1cf.076b.GAE@google.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <6b3423bc.00b9346b.be1cf.076b.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 2:18 PM, syzbot wrote:
> Hello,
> 
> syzbot found the following issue on:
> 
> HEAD commit:    7fb701e686ca Add linux-next specific files for 20261229
> git tree:       linux-next
> console+strace: https://syzkaller.appspot.com/x/log.txt?x=15c298f3580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=63a20815b6d17cb3
> dashboard link: https://syzkaller.appspot.com/bug?extid=55a5a97d1dfcca64c9d9
> compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=16fb2f83580000
> C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1319585b580000
> 
> Downloadable assets:
> disk image: https://storage.googleapis.com/syzbot-assets/d43eb1c3332b/disk-7fb701e6.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/7316fc74252e/vmlinux-7fb701e6.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/cad9938f4918/bzImage-7fb701e6.xz
> 
> The issue was bisected by AI to:
> 
> commit e53149d853859d3c3ca9d0b1a12e1c7a6aa923ab
> Author: Jens Axboe <axboe@kernel.dk>
> Date:   Tue Dec 22 20:06:10 2026 +0000
> 
>     io_uring/net: pass on the wakeup when a polled accept fails

This should fix it:


diff --git a/io_uring/net.c b/io_uring/net.c
index f154fb18b36f..e3115ff462af 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1777,6 +1777,8 @@ void io_accept_fail(struct io_kiocb *req)
 	struct poll_table_struct pt = { ._key = EPOLLIN };
 	struct socket *sock;
 
+	if (!req->file)
+		return;
 	if (!(req->flags & REQ_F_POLLED))
 		return;
 	sock = sock_from_file(req->file);

-- 
Jens Axboe
