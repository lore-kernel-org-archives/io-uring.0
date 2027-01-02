Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798908747;
	b=U/PuuBxtg0VlFxGcUAaQ00ZMMyLVBMCW60MpeGAhtk00EfBCXyJ5OGVDyZ6CLcBb0tLk
	 OnZYO9atNhytp3ijchmjrcmmZ+YuJPU5qYhgnGZcsZJ9fBzGNqtIB01C+5LcLl9gsmxdB
	 GO91w+B5QW3vd+WqbhLHamQQNsNiuuCPa4gTXvSsL3/PcuUD/tcq1gIBaJu9QNC4h6HWD
	 3Ho/U/5gAZBlzAgD+cxsu+zm8PcJzjtRN8o1X56uylBsJKEAjJmiPt6SdpZEc7EF2pqTb
	 RzfISXsJWZDj7RuryS0xNo9ExLoBS+NIZNFFaNAs6615y1aSy3w1Gqb3D0L9YuvOV1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798908747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=LqRLY2JgV0V3Vcg33NiwwQE1u4WRzuJFsE7WAbeBEq4=;
	b=Pq+CoCuS98+v04GnO2CDA6dwG3C9Q5EtSqulfsjKa7NLut1YvnRGhF+g3tm/DKUdM+vF
	 KAatbTE+tey9j3s/c/JVFCJpuFl4Mig8gFF4WUc6C+ZPKCFkx4+8ZisVQAe/xC/3dFb+z
	 m/ck7KJZvU2ARANRupbIkwXXITDy/uK7wNw2onNOqzpsXkgXeUkw5lO+JIdb6rqgxndx0
	 i85WRQQ0I51SYIUJ/UxfeqYXFYjAI0rtRAYVm6jeTaYivgJT7DzJ4aKp2baEcWmtFMTe3
	 ojobjsK1AzqayorBZqAvmBPmJKgIS3zxMOa7sFMg5uoA1kiKHgg1ij8zTvXjL+TuROQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="NpBAcRy/";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF685606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 16:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF685606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NpBAcRy/
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso9343735c88.1
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 08:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798908746; x=1799513546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqRLY2JgV0V3Vcg33NiwwQE1u4WRzuJFsE7WAbeBEq4=;
        b=NpBAcRy/CmXU8wXK4dXZJSLt45ZSM31RfCiAjwRrzyr0TdzlDwHQyGpXg7pffALkb4
         F6KnfqTMgBOjVAh4iIxnP1zK0kET1Ux0ZL7Z7QORnG7jQCJlln0Y7MU5ZuXpAILG0wjB
         aNzoC2w6hUdFQdQVm2MbF38ELUaaPLsWQozavjCAW1SNmsnOftbt5IqYQebv2P4K9eev
         lrAuQDvUHU65uz6SEf4/+VQ3NsPpNq4ZtEQARkbkNXiUy0HLWALtUl28/pXd4hkOE9Hq
         RtzXgmWMS0ANkmYcv7Bqzz7xKEfPBs6CyuUrRFzF9PUMYzKuC9o9sKFGRdTGE8hamYim
         oVRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908746; x=1799513546;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LqRLY2JgV0V3Vcg33NiwwQE1u4WRzuJFsE7WAbeBEq4=;
        b=vKIUwmr2g8Z1PiKuJvMDZ22I/SC05tg+psT1Z5wZktfihHlYrrRDg+8dfHenALW6XJ
         rZDm6zHOHC1nL5ca2+Ul85EmARXxWSy+SxbUGPw4Aj45L4LJ0HfKpJYiF9iKJySo5EWg
         2CZeIgpjGUWvvDvw7dcyczPqtb20Gbq7E6+6CJu6bCsgwzyk2SjcS8NHf2Zk4hKsyFZG
         AUXXT8jbbDe97aBfuvrq5s2qAQBsz7KwmBATMvWRRPnKPBSAvkGQbMEoSv9Ezh3T6D1o
         F7hRRhqSz2j4xwAqwE/p9N5wSShhKlPpXosRQDHcz8ZG3D5UXbDyqfV0FkfgWSDcB2Dn
         9oVA==
X-Gm-Message-State: AB4q+uEDAPukmr69xk5cS9ZUzqpVE3HoVG8dYn+6wXPB/j4HEJymKUGp
	FvSVXJ8dsXlgmP/q20VQSf+U5FdA5ySKQRcWZwgX5OKsjRv9Y9Wx/72FmgBre4szAsE=
X-Gm-Gg: AZFdTZfOuLFCHFCMnWyvaoqFmrmAAJutTLIlbxiemh2nSxaAKx2IbI8yQQsMQr6fjRo
	+hbkMEX+DnudpND5XaEwNjCdYnKlIcbkAH8hsYtysbUCkkO25hi+5lG00bMgWjdp8buXZ2TqodF
	1lRjZ8DeCcRUTbGHPPJJk7QDCRsLEccTikcIKOx9HUGWVL7+zvsMbXbG8F5rIoJyFiDRSJ63sjp
	17M5Ql3/dxChIzhjYAHkxELCMhVLgRoCJh4hpRFbXQ2ouLMGFcMOmui5rJe9aC3cI5NXeIDPXpM
	VLtg24rGXLESCF5QnFeW8XWIcosOtNxx3C6+ZSGg/QjmAIKjzTUB2NnZSrcLHnk+xYz+ky/EQpK
	6CJ9l9TP3/T+3Ez3wCrkW8+iM2eQXytg1gul7oTlsqH6iMPq73NuIAYnist2KXNEfDUfU44QgFm
	fHEA0p2OD9d1Tx0bSJIlX/3vvXol0cAVilnoLrPxOPmYiqDDBu5qgMpo8n4098NCwh05z33Zx8I
	75cyf7+mhhdFao67PRP1A9DyA0uM/b0bqiwS1xQXzfrxR/v8qeQzYSjDNAnM12VA5q0KYsUi9yA
	TemgOyep6jWdIq0IeIDpFtKvTHXPHDshbZHL+2I4MRl20paDClEpNDp0VERvBDWcK1rryiDIi0C
	LVWnuyO+tpNo7oBdUwrXbHAZqZDtgX5xBL4T0YWTrOMSfL7nJlS6M3/a/pOT0eb48pabu3QZQ
X-Received: by 2002:a05:7023:e47:20b0:1bb:4ee3:95cb with SMTP id a92af1059eb24-1c9b731ba07mr36272907c88.12.1798908746029;
        Sat, 02 Jan 2027 08:52:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm121652616c88.3.2027.01.02.08.52.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:52:25 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 dangyuyan <dangyuyan0427@gmail.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20270102034151.1277-1-dangyuyan0427@gmail.com>
References: <20270102034151.1277-1-dangyuyan0427@gmail.com>
Subject: Re: [PATCH] io_uring/mock_file: do not queue async hrtimer for
 synchronous kiocbs
Message-Id: <179890874520.645859.7686413312736017298.b4-ty@b4>
Date: Sat, 02 Jan 2027 09:52:25 -0700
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

On Sat, 02 Jan 2027 11:41:51 +0800, dangyuyan wrote:
> io_mock_read_iter() and io_mock_write_iter() call io_mock_delay_rw()
> whenever mf->rw_delay_ns is non-zero without checking is_sync_kiocb(iocb).
> 
> When userspace performs a synchronous read()/write() on a mock file with
> rw_delay_ns > 0, new_sync_read()/new_sync_write() passes an on-stack
> struct kiocb with ki_complete == NULL. io_mock_delay_rw() arms an hrtimer
> referencing that on-stack kiocb and returns -EIOCBQUEUED, which hits
> BUG_ON(ret == -EIOCBQUEUED) in fs/read_write.c and then triggers a hard-IRQ
> NULL function pointer dereference (and stack UAF) when
> io_mock_rw_timer_expired() invokes iocb->ki_complete().
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring/mock_file: do not queue async hrtimer for synchronous kiocbs
      commit: 9d2cac6dea1d4f3c49b0e4f4409e90aec99ac34a

Best regards,
-- 
Jens Axboe



