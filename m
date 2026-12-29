Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580788;
	b=4PVpcmmPPgwycTbwQzOFkVXMAk0WUDNOHxgXTR0puUIvOWS6Dhoi7zaXue5qLkNfyk+Q
	 uA/oUTbBIz1XRCPAMmGjxrcBHEz6jitr8eeUSiz2KdA/2J+QSqe4xREjqof4Q61pnUzRQ
	 p7V+NOHNoVfOdRhsXRfP5e2mQlx4f1c4B9VYKEdOaqmlhMG9BHPCAoHMmKBFU0mmLuXjM
	 BwlRnDcH+6fw/FdewVmvaepYziZGvKCa4XReK9P8Tm1ra3zMLHAeqp32smxnuWKfZGKx9
	 bVfymtZW9S85E/6eBsPLfaSjGCjsqGNpytmod2nBtySrfE9zFoHkj/wB6rc3vxNk7wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=0hOg2kUrPfQVDrvvfOPV/QSkm5TgEU8rfRMqmgPOmTE=;
	b=ypgLRXL1b+ConsT1ZyXJQgl1RiIjf0yEZMuUxDS5hCQ7JrrnZxrYj3Nb/mvJIspYZ4Mi
	 X/mlbBNNHaKbs2wve/EA9jjStZ6Wk3owb6jroUcpeDDMaPLJmW0uz8fW5GmjrU6ymZfLZ
	 XXWSb06mFEDbb+mlnU1wYz+U8g1lROKAXv0SeIXbLCEFEMwXBBaiQgYTBgQVKDBOWTQQ3
	 AHSU3VMQXyLjv5Wmw3Sfe9zIZ88Mqp81VTOi0e10jKBq2624K6dQpey2kjcbOk/MMyACC
	 58DooPWoEp5C6ZkFtoZe8bHhKLmvur18baydx/DXaDAROAtw9xMNJPTZp70clQ9l2uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sDvAC03x;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48CB606A31F
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 21:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A48CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sDvAC03x
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d60183f9so5220366c88.1
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 13:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798580787; x=1799185587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0hOg2kUrPfQVDrvvfOPV/QSkm5TgEU8rfRMqmgPOmTE=;
        b=sDvAC03xQinhi6tNHLUwiwZdj/IZ2B6BoceHbe8s8FBIc2iKkbC5lN5CwhhmbZnDhc
         /xnqiSF8JV5u4Rvn88ty8I3ZMcv/AM0eEoV/Rr+XH5IkGB1BrWCD8PnpXYl9wI6Sbkp4
         oj3ITyX2QkoyoOSRNI7JkBFdYZ/LrAVodsDeC7PShTSJM7a8lL3oqmCUVOqKa6EUT80e
         D/tE6G71IKtMXqQsVKQjSHE0QslR2VoJjmdUlpN6O2S/1MGNmTTCk9bSrXnKpuhO+WHH
         3XIDWWqDhEQUNc8a5HwPARSL1BHYOhHGyKDN+tD3rTRvX/SdzlEv1DfdYWFMLKREkSIh
         xRaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580787; x=1799185587;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hOg2kUrPfQVDrvvfOPV/QSkm5TgEU8rfRMqmgPOmTE=;
        b=m0XAmTM8IrXVrlwOq9obVEdLGVsdqV7ID+6piyUI2xDXBiUdQwFxWhBugZDwZczXw1
         SG1aipBavsqSC6W9oYxDtfWtpPVK83EIKhcIxx12A5Ww7OlVvunek0fh09D/Oos38S0E
         U3eWxAg+bFj8mACIkFh2rLXxYBQODKpML6+VntMOTVIEKbMfRF9HubCUr4iHDyV2UdVL
         zbVPU+hWZTM67YOQSt4SKrBIYoB2fR6HDv6tRyaOJet2J6adJ9Lj62ATGqZnlQpKI5/l
         VmkpVp1yYd2uFTMIwJ4eG7FdEuVdDXguc7OPzNub48BGKQBXi3LEfDfFrX8HYsa3l4mI
         JSkg==
X-Gm-Message-State: AB4q+uFwMIABvYoujgxofYt05+moYRL+OsL54S3Y/em2wgik4brN7t2z
	KuQVhnQ5+jmtBQJK40ufluofssX4bitHLo1URtfyDAaDEp63czUopGUL0eau7lX1XhFpxMr5ViN
	mDwC8s1s=
X-Gm-Gg: AZFdTZe1AlVVSGXS+TnGNJoaDPpZGl0mQiw07rB33zr7mYNViKBJWwSbBO2skqqtqLq
	FLDzmVt3FHgmUzymg96Qvck98hmZhtX6fEsPnZzerlSr+6uPlT5hmWMh44c9Dq9/h7rAJzV4K2f
	RvcWFRSAbGRhGZSgsmF/hQA2BQxcZawOxKepsQFWX2rkrNL6n5NwmfisscAcbeb1oA0ni7I3moQ
	o+uXHtRNDO77MtYu98QReRv9YfSpGRWv1Ji27liA6l41uK/mRBDfqR8Kjb4uChxZU0xktjKqc96
	+Sbz7mRXqUqV9Yu1X1NEY6AZ8W3I218mE8SoMJHj8TQOgcfc+i2iTJ4PbxWiCO8TrcTDE4/G7ER
	f735sfhN6rUobgCxkfVTMbqLRRTHnyR49HLKi5WUt3hG1XmfMQRAhKsYtA0CJQje+/zLmGoNZIU
	0yhIZEIhosC1rJmUmY8JqdMzdCgzSkAz8txncWZuwUgRl4iinD9uki7dY/q5rlexYCQduBforD6
	5kyRg0vltdm5wO+i2KTkRf6JvBvpY6ChF7YeMHTPa8blVher5u/OQ9nPmcTURSGx47VnLnoieHC
	C4p9RotklD1gilTElKZ4STo2s49cTk3pK0ub+8yVn0wn9S0w8FqR60QAhX1mBQtoEq1FpjAwRXq
	k3Yu0eKigC/cZpgzYAOV4OIBnxLSCq2tgZ2PNdPoyOM/Ed0teGbZajw/em/F8oKTCE49XzT0E
X-Received: by 2002:a05:701a:8152:10b0:1b6:aa23:a37c with SMTP id a92af1059eb24-1c9b3738800mr25553036c88.3.1798580786660;
        Tue, 29 Dec 2026 13:46:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm103966236c88.8.2026.12.29.13.46.26
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 13:46:26 -0800 (PST)
Message-ID: <52cbdafe-76c0-4594-9cc4-4b87acaea65f@kernel.dk>
Date: Tue, 29 Dec 2026 14:46:25 -0700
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
Content-Language: en-US
To: io-uring <io-uring@vger.kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH] io_uring/net: skip wakeup in accept failure if file has been
 put
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

If a failure path comes in from io_wq_submit_work(), the file has
already been put and req->file is NULL. Hence when task_work runs
from io_req_task_cancel() -> io_req_defer_failed() -> fail_fn(),
req->file is no longer the original file, it has been cleared.

For that case, the wakeup path never claimed an exclusive ownership,
hence there's no risk of a missed wakeup in the first place.

Fixes: e53149d85385 ("io_uring/net: pass on the wakeup when a polled accept fails")
Reported-by: syzbot+55a5a97d1dfcca64c9d9@syzkaller.appspotmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>

---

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

