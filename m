Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411965;
	b=j4RSyL3qMk1mAoUDyCjD1QrPxqnwlCk0UTkM8DcnAPAzmvdRaM3HdgTswng/+6AI9u89
	 dqLlR7pNjdhDd35/IUNIOZYyk47ANmrxpxtcgGzXmwM3iSwFjius3mq1Ug71faBtypupO
	 Z4Y0ubgSpSAWFqurnPL1Fl+2ek7BMWPhSP0IxdCVUxqv8ggyrdGWr4Oa/XW+slC4ySKQH
	 y/+mhYXbOXhcH+9or9nlTu51wFsoJprsg3AbCvUpxYSFDrzqxizf20H5hcRxhpkqr3aRL
	 OpgZKFEXR4qz66CtTjR9zqpT9E6ZTXDUzQRJDu9QsKlOBHQzfjK7gzACk2T2cItzV7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=gS4Rb1XYT+dynI166WALzjBGWRRA179sHMJXc5QP/PM=;
	b=r9+Q+C3j+yJHDeXjESFdtTD/o6qlF3I4n9ja133gA4lAXuzhblAFl3zmlj8Z6U/trLb7
	 xD867+SuKsPKZPn2Nt2lhj54lgEqEhVyNkV+69fFQY96JBCY6jhCWSebRIv5MewZHjWjw
	 PPizu0XlyWfHByIKyJ+SBFSqGmLCFkKq38lJNaNjdcyzWOtaOvszvCgJJm4EooPz7TttW
	 4d7HyCMUKpY974SzUUnSErDzrKs/UjtsIVzz8VLWz9C6NeWSeUiMGSCOOAFvlOUCgI2/J
	 /KV1P8qUdaLCG93iwV5et5hZfFw7LPDBDYQcUSCwMSrzHPW6Ia3U+wOgHmuanW1dRPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eiRTIAqp;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB252606A322
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 19:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB252606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eiRTIAqp
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so2696237c88.0
        for <io-uring@vger.kernel.org>; Fri, 04 Dec 2026 11:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796411964; x=1797016764; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gS4Rb1XYT+dynI166WALzjBGWRRA179sHMJXc5QP/PM=;
        b=eiRTIAqpFP5uTntX15iHDsX5XCzQ/mkpuT7OyeCPY8FDobDBwrRA+qNVzgYXdOFcTF
         AN/9Y7SqGA/FwEub07xwE7YFm5IzsiXOs6l7ZNBB5ne+mO4QVzeFH5NakbR8FxhZUAH0
         wcA7uuDGepLXd+g9c4u7vUO2TFf+sUGK4I6e/Rjh3irFoc8tN2sdF8GoxZ8afZaeZUg5
         pebNCUht8J7bD1mLG63prOTlASqJNjczUwfw4KGrgE9YkIsYyx5oEXixnbFnuWu93Hca
         OYV0+g/gjQIfH/j1N2qYwt4X6UD78rPa6Sl0CT63Y/ljznv+d6bgVH1dKCHwDAPw0Cc4
         p+hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411964; x=1797016764;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gS4Rb1XYT+dynI166WALzjBGWRRA179sHMJXc5QP/PM=;
        b=HRf/+1ffrqYPjjGeP6jWb6GfjLZn4oWKGg1djw6GrACEHZPzR3vBrpXndJJqd2+h9M
         uO2tse/SWV1MlmaElrXqluFBbTGbG6ZQ26MRdMQoA7sjfy614bnxVxbVuwBPL/z3W3sW
         cOKKd2ASU48QhsBPloM/6C41qLwpjPQSzp5ar8QyogV2saJgDXxRyKQsCudGLjmDOKGY
         9zUH9awSPtymxsAEbfwHM70kHPE16mUzV1sG5f9nGug1Wh67rs5kfsKqJs5U3Z2B0M2H
         3ZfmYRW3yeLIL06PChpU1bV4et2w3xN6O1uDc80kSV5AMDGph0aNzLlN2s791FiTGDcJ
         hINw==
X-Forwarded-Encrypted: i=1; AL+hErFSwRozb4jjqt5Ma5NnWbR6T1Op7Z2LM6mfiEuYoecuacpo4W44jTzyomdyYnZy9Zpbo/HzBUkKoQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXVA0AoooiQLRfobtcDsAlHQQVoFiGauwMC8fpWSPK9MOhnJxW
	2QEbMgbOWUvW3+GQxmtngAdBhwBKMmuwAfK/NksrzNhleDvu3A+niSgF1rhc9DQ5m8A=
X-Gm-Gg: AZFdTZdcC5TOXu8qu1nYb7IWwdDpj9+ArmRieGH0WSaWZWkZox04+pRuLtk8g+32oys
	eHiVfikbWYpuqsVk2cuZ8jeYHbrpoQ9eoguvcGK0Q7l9Jm85gPqCh4k4I0TTflSEzKhUbRWPkSp
	GgJIIy1dokvF0IzJAaWvVdUBdfDqKXgRwRuB3JJ4e3UlVcxb1OnqccOjaQ43/j4jFIyVnOKeFkY
	FMeFbb1jdPoSrpUp+v7p/PjztZOUt8ACStSEx1WzAzyHZM/7UkEcCiv66oaITMEEgQ7tc3AP0Vd
	W3efJc/1O6PGo1gLLx4yS0Y3xn/+zYOaN/3IuEk6swO+S0MOQA5eUJ9rjpi/X0OxoKfdkbGfplV
	IfBdSEkRknCmTkNxyGkuGbn6IMUeOPreFsR1ExvCQXbnazq0l37b8cbx025RBjZCZeWZmhyOb4A
	ihkbIEvBhO8m9ulSCIGlb2P/9IlrabwrKyqbsRxt8Z25k9I/ZjLFXTGCySZyH96E0igpGP0WBRD
	5WmR9oyH68b79/b+JXWsd1lVrp/s0IjVFy4d6Z0HBki9qb7KFUEzcAmkWGVPF4y6iERQffiq7Nn
	BX2g3rigSpBvMgkRAG75qRLATolIi/1c6IllHXxcfq50p9LKc4WU2pHako0JgI0B0hei0Hcck5R
	Pwzw99uk4YYlvlUWUMl9cbbjJW2MXReS/iQU428SJUJzxAu7w
X-Received: by 2002:a05:7300:dd46:b0:381:9593:9984 with SMTP id 5a478bee46e88-3875218c5d7mr2631593eec.37.1796411963656;
        Fri, 04 Dec 2026 11:19:23 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10917097eec.19.2026.12.04.11.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:19:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Andrea Parri <parri.andrea@gmail.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, 
 Josef Bacik <josef@toxicpanda.com>, 
 Cen Zhang <cenzhang@linux.microsoft.com>, io-uring@vger.kernel.org
In-Reply-To: <20261204184949.185716-1-parri.andrea@gmail.com>
References: <20261204184949.185716-1-parri.andrea@gmail.com>
Subject: Re: [PATCH] io_uring/cancel: arm local work wakeups only for
 submitter
Message-Id: <179641196277.96022.3880227224632287953.b4-ty@b4>
Date: Fri, 04 Dec 2026 12:19:22 -0700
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


On Fri, 04 Dec 2026 19:49:49 +0100, Andrea Parri wrote:
> io_uring_try_cancel_requests() arms cq_wait_nr on every DEFER_TASKRUN
> ring it visits, so that io_req_local_work_add() wakes the caller.  The
> wakeup goes to submitter_task, which need not be the caller.  A
> cancelling task can visit a ring whose local work belongs to another
> task, and ring release and io_ring_exit_work() call in as well.
> 
> A cancelling task can also visit a ring that is still disabled, where
> submitter_task is NULL.  A later ZCRX event then passes it to
> wake_up_state():
> 
> [...]

Applied, thanks!

[1/1] io_uring/cancel: arm local work wakeups only for submitter
      commit: 709d9af776febf3a0773727939742460a55e14e2

Best regards,
-- 
Jens Axboe



