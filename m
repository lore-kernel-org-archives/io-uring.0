Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965600;
	b=2HnyzHKc/PWkItJ4ORnE7XwqgwnP4qEukW0MXGmC7w+IEcuop7q/ong/AHcV5m7IdU/T
	 ZTz9JulD/Nhp45B3+gVBf3h3zgHXMJHOLAk7VUPDo33mU4fs9PgJjTvI0rbjY110yV0Ey
	 F8MuIVI++lfv71gJMrNcb1F1D8txhMEHyX4X6qMPFrkEVYVZ+4v4/ebZRy/PoHYkBn9vf
	 DaBDkMasab2LwXCuWgEYiVOU4G3GVNLt2kSEIvymLbNRMwOWsYALz+CUOR9MRYKcFsItS
	 a8zy98vZVMEt52gs1Is8LcguqIOlugMSSosFZKvhJNrr+uH5Pv3K4iQnq9vwDtxgklg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=NjxmFDydktw1En3aE/O2w47MgoeOIKgO2+awNB+KT9A=;
	b=nm5cHdvyrUY5wZWXO6XZOjpyu3DCTxhGa0LOnVmBCyYXYYxL6Tm6EQx4HDiQnEqlF/ZE
	 cMdUivcH2bkANnOtUjpSZ+pPMxniL2DTMWNmoOSF4iElvlk5XKcI6jWstaFnyOopcSkd2
	 C4ExglMGcS0Thmrr/Ge7pODBZhy95zZxiPI0j2ySl4AK1cbLfbgqawKeWrOnNz/2Ta7Th
	 fSDZtyiB/FnCX0kq8tAuvjxR9qJzXPLomi3TEoX7zaWjAPs8EsIrxx+6X87FFVoem8JUm
	 WfMTm3yMKzXFj2OwiQG7YPW4Qm3StRbOCckPMJLU5/Ed9ynRHcVXddfdsr6bDKiCtMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vcRp8N1o;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5399606A31A
	for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 18:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5399606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vcRp8N1o
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adaf3b69aso1159172eec.0
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 10:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797965599; x=1798570399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NjxmFDydktw1En3aE/O2w47MgoeOIKgO2+awNB+KT9A=;
        b=vcRp8N1o48TxRupeh52ESh6oi+0PAIPAaOl1BcVfc8TwWNfT313mtyp2FAgJmkuAXs
         HL5mwTnv7ez+JCBBxo7vC+wCnQZZ8CRT133zGWA00yw+W2TyXcejh6/zEyj2g9qiSpx9
         Mu6NOQzaoNALcObgRXbnkG15g2kDd2TtYZry593MqwgzhaDl/Mgwlvo9L2iP/heWQLzD
         DJx7QQ81fex+CCjUJwL4/+JkR8PbVPw1tma20JYqasjVL8qpYpZgC+U4OOJRRegDn43d
         rdiGXc23ANAklyrq2YqdQSh79JNo6PWBak+iRaUn5r/aj+CDgsgX/5DQhUeUt5HFr6Sc
         TPSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965599; x=1798570399;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjxmFDydktw1En3aE/O2w47MgoeOIKgO2+awNB+KT9A=;
        b=UMoDhibBbq5E20hkqsNn4Qe1+X21zCg1PtmmYo7yXYMmUNshsj5aOP28Auv13NUF6P
         pSnX/8nkxkGdoeZ0fr9zFWOMF5oE3E5UaWNZjDTo7kuOau8/Y3z41Ct6AGZljl00oVQd
         SgDAJQSI9JnMmfWf0EkTG/uvbXZjj3DiMidx7be/VWEwyhifjzS6/20Q+LF0Y+3gRB+j
         zcP3g8ImsqXjbRkEPnh0kAOieUb/somV5sk0PJZTUHnpmaq2N/7DQr17Rin95Onwp4My
         DnizHcdvP8JFNpEaauJgSinuKPF6ZEnU03Nojo4G7msnFyTYIJTE4idNAMFzsW9TFLBG
         7THg==
X-Gm-Message-State: AB4q+uFRAp+RXB1sbn2kk5ZWOoN+57Edfh2DmZd4d/mgUhy3nlCHoC45
	Jc5344Tn1cd4CNde8fmmyUsAC56UgJ25hWqt/TkmoF0zgJZMBgXHABs/AX8PtMKW6dHTStUCYjQ
	KGhQA0Jo=
X-Gm-Gg: AZFdTZd2ZAGDootB5UDRjxPXn/FXKPtKI8nTSpfNmyE7btQfveesgkWRzxStOxv3hmS
	9V9OjA7YHiaxhrQYWtTb/kUye2JRop/FPqdP/H8Aygls0395QBdc41oUV4/1DTt8C3v+Mhb4K28
	SnW8V3BCBxRCKXrrdhb/5JFUt/DQXUHCYlJOj50cLwtJxWrs6e9848J8MQr/Zs4850jEg6SWCvO
	vdyyKmszpDi8sS4xhyGwTd/cRunZCOkYRJ6rKdj985KQmZ6t4vAAlH3liqo5465p8ZHkkKMtQJd
	S8A4AX3+APchE5kX0IJhn/YIWjWHATebsiiL2XQM+AgDPSv7/KJKRoswSmT10Q9E2rqZeA9XiuF
	eeRfLcByekCofgCNjoLTTgz7CV/YvGAHks9Oai27xz9LXdNkLt7HjKmWkWiEJFk8hCS5IzPFSNB
	tGdVnsGxt9GOCtBHJxfyRhziFRSrdndpb85/OJrA20OQQpTZtMJ62DPSuPdlUVqlP0LtyA7Wd2V
	JIGBRkdFQLJBlZplCLSTUevsmlsN6HgGwPXOmVVEyalN4cDcrPVftEek1eVQ4RzYo9pMHGpW0sy
	AesUF9SSP4cDJQ6q5TIe4JUprEx5+4K0VVK20+yS9AECysHZfuOmcyztTihN6nKIm8iUZiNSWpx
	usrqpR1mdM7MDp66qDefhTUGZtcDIK8v6DO1qAArQD8wGNdpuWz+9TKVYz150aAfrR8357nBvFF
	iy5ygxVaj49k4Xfmks5cN+Cta4eT2FSw==
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr4006246eec.15.1797965598611;
        Tue, 22 Dec 2026 10:53:18 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm44363990eec.24.2026.12.22.10.53.18
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 10:53:18 -0800 (PST)
Message-ID: <4104bcda-8ba6-413f-96cc-352dab679537@kernel.dk>
Date: Tue, 22 Dec 2026 11:53:17 -0700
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
Subject: [PATCH] io_uring/net: send a blocking connect() that got -EAGAIN
 straight to io-wq
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

IORING_OP_CONNECT on a blocking AF_UNIX stream socket gets -EAGAIN from
the nonblocking attempt when the listener's backlog is full. The request
then arms a poll for EPOLLOUT, but an unconnected stream socket reports
EPOLLOUT right away, before the backlog drains. So the poll is ready as
soon as it is armed, the request is retried from task_work, fails with
-EAGAIN again, and so on until the apoll retry limit is hit. Only then
is it punted to io-wq, where the connect sleeps until the listener
accepts.

Commit 71537ed81110 ("io_uring/net: don't retry a non-blocking connect()
that fails with -EAGAIN") handled O_NONBLOCK sockets, by completing the
request. A blocking socket has to wait instead, and the poll can't tell
for how long. Add REQ_F_NO_APOLL, which makes io_arm_poll_handler()
return IO_APOLL_ABORTED, and set it for this case. The request then goes
to io-wq at once, which is where it ended up anyway, and a cancelation
finds it there. -EINPROGRESS and the one -ECONNABORTED retry still use
poll.

Closes: https://github.com/axboe/liburing/issues/1706
Signed-off-by: Jens Axboe <axboe@kernel.dk>

---

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 50f35ab4d004..a3869d3da01a 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -626,6 +626,7 @@ enum {
 	REQ_F_SQE_COPIED_BIT,
 	REQ_F_IOPOLL_BIT,
 	REQ_F_DMABUF_BIT,
+	REQ_F_NO_APOLL_BIT,
 
 	/* not a real bit, just to check we're not overflowing the space */
 	__REQ_F_LAST_BIT,
@@ -723,6 +724,8 @@ enum {
 	REQ_F_IOPOLL		= IO_REQ_FLAG(REQ_F_IOPOLL_BIT),
 	/* there is a dma map attached to request that needs to be dropped */
 	REQ_F_DMABUF		= IO_REQ_FLAG(REQ_F_DMABUF_BIT),
+	/* a poll on the file doesn't tell when to retry, use io-wq instead */
+	REQ_F_NO_APOLL		= IO_REQ_FLAG(REQ_F_NO_APOLL_BIT),
 };
 
 struct io_tw_req {
diff --git a/io_uring/net.c b/io_uring/net.c
index 5753d2727495..5fcf42698b07 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1983,6 +1983,12 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 			 * with -EAGAIN, like connect(2) does.
 			 */
 			goto out;
+		} else {
+			/*
+			 * Go straight to io-wq and have connect sleep, rather
+			 * than bounce N times. This keeps it discoverable too.
+			 */
+			io_req_set_flags(req, REQ_F_NO_APOLL);
 		}
 		return -EAGAIN;
 	}
diff --git a/io_uring/poll.c b/io_uring/poll.c
index ccea952e3fcc..a8eee1e32ccc 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -746,7 +746,7 @@ int io_arm_poll_handler(struct io_kiocb *req, unsigned issue_flags)
 
 	if (!def->pollin && !def->pollout)
 		return IO_APOLL_ABORTED;
-	if (!io_file_can_poll(req))
+	if (!io_file_can_poll(req) || (req->flags & REQ_F_NO_APOLL))
 		return IO_APOLL_ABORTED;
 
 	if (def->pollin) {

-- 
Jens Axboe

