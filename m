Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833771;
	b=i/7E7Mn2filV/uw7+jVywyOI0IdnH/dYCtAcj/AjUdhpP4ENmXsP/OTkCieSQqU+Rz4X
	 SPWn1eGSx+TLYqYFr5EgR55zoA8Kg9bXirU+hltmiyOd+Z2aFtqgRTLDdOm3M3yrlEVe7
	 IVMJHwjqpxYtcpE63/tzMDvJyf4MexdfkhsHtLv4lVYXEmduzFwW69J7FNHlRttFoPshq
	 xu6nXqvjNxzETebCkJcwsOzXfJzQq9P1LFi1Jgp1gkGarwV5KIyyEsHyktiZffi5iX5uf
	 iDqP71EYli6X5uMax70goj32Mct6ybOg+Iin+MavTQyxjRcn32/Td36uAgWrjQO9KeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hnq7qNEPUHbLpBy8r5sfBVE2jhirf4tKvNVB76fxPfg=;
	b=hCeN+OPH784kMPs67Ims1eXIJcoy6fBasSMuS2UYbVCCRJObSbpG/VGqghhw85JGOGWD
	 gsL/KGT9BTV4MwjPXAFgzihmjLgTvMtTq3Z7eRLgNPTovP29J6d6f0W5AePipbeMbsgG+
	 1pTDisBmNfV+RIBW//spBCx616fJ0E5d2nsDr+x6SFImK+XXmVuC2XKf3rr+Hu+6k6K1x
	 /ceTXKPDWkV6jCz1soDiti7mpJZHy9Bm494MfhWJD+f9rhkepzkTgoc6S5NKxKfk6LDij
	 JhA2UNjjCzcUmotVEIH/OPrzfjEFPs0LjkcvOxdDwLnBoLUtaF0sjJd0uDYVzOzndXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=opprBFSu;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0F1606A688
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0F1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=opprBFSu
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-51bc4737b41so3708874fac.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:02:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833770; x=1799438570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnq7qNEPUHbLpBy8r5sfBVE2jhirf4tKvNVB76fxPfg=;
        b=opprBFSuex4RBn26/6ksW4EA50+BVgvY01EyWnoQDYR0nGsxmya074EmvYOJ6Xv2TJ
         oQyp4hj4HNYoHfsIRu03gKd/abDIVLO6O9v4LDMQ8Y7Usw5xhrJRRm5zNkXqrqAXpm7A
         RtDb+n1TyDzwfdAHlhGfUYLk82n0kOandibYZyyVQZo8qpjkhDS1iSW131xUo3PKQG7t
         KqQh6IymuAbLmfl2tpiFdL3kkCRBaGH3jSuM8KQW0ISje9qtBpMeeWkY1PG58zdpoeeH
         VVzXZ0uVi94JjZ9w4QZsff65tSLcVpZLN+j1F7tofcTb6OUZbYEInlQPulf/ymF57Waw
         jtSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833770; x=1799438570;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnq7qNEPUHbLpBy8r5sfBVE2jhirf4tKvNVB76fxPfg=;
        b=dquH59g4ypC6/lhiXCg/BnqE6fkaNEfI/h6Q/5yBq/PH//KujSmN/mK4rxRSacPgbj
         imtCfDi8j+OJjygndWrs6j6aj1kGI0GjIzY5+ZJ8DnulsNZgspyIKrhgaSESztMdtmpX
         YjOzfQrg7+UpRclHmGBak5EnA9bsK2tYrRKciJXmEBSbFyomk5QsHWwel1iKgyhl4av5
         XiQ90YxbCrnNYUP9YVndEBWwW/EcIYrIEhedMKhi4SZoESivlgaEUYEzN+6Es8gu2JXU
         r7AckIpziBQZbBgJn4iVrnO/XwUFkXxjoFxQPQO60hS02jNA/uFKAWrcki2KvyDKGdq0
         6iMw==
X-Gm-Message-State: AB4q+uGykMM8iMSoz387gsa5CvarYeNs3HM225inWObAu96YU8lMDSLh
	tpVjL4CE1l+t0u0sk2JxIt9LkZ0ypMgm8Ot3hpTBMyVWTYeVpw0l7voXS4MpbnHxgbVyG8+AGTV
	Cc7PaM/k=
X-Gm-Gg: AZFdTZdKAEE06YdsrkxtHvJD7a30P1jo3htbGtr0wRN5Q5H20bM9ufEXSSiDlNpIUNa
	tcJt9APaprzbFMPinQP8HGnmQ3s3cQulpaf00nxd5NrGZJXErz7D47I/C3KPouWsxaRW9XtLBEb
	Ch7IcdudH3L1VuUM9m4VKpIS+pCKhxxNj5O2wUZP/JzjnKfnvXpkoPkosizmi1/YDlnY6ntUDm6
	hLazpT5XBrTf7C68RsqTu9aADJuvhFUEI9p/bONNpJHvnwk7Sbgxk7Fd9/v5xooMyqGacOAahnr
	7CJJXAz/0wHWhrEQ7zUuUOJViPW3ag+uaBXaKUHuvEX4eaoRxa3Bddkw6e0Ai0N49eoS3KYVt2w
	iLRFWWqUGdu4or2Q5UsPasEE7354ICaOYzWGqvzWoWm5xBcs2So+ZIJcmKOP1GdYHjRECsA6KQY
	cEjdg0GaP+lOo6nFkktyUoRW3OYOmO/wJm/e6tKIWoV86sPrKaaRX3lycJyUQao6S5k7+gD6xU/
	XhYnOpJw6xPA31Rplgu7by1RZyus47YG289qpUEp98OVY8YPRc9rGEKr8D5/ySX/ivqRkT3MqMi
	rE2cNyk4bYoWHg8erwprQLlRJ0LBKMCNeRoHJkJD5WL6NguOdG2d6n1kVQ7tmIDeVlz05Pceyw1
	zQl32t0ow9SNZ6iAi9Cyp2cms2RYo6dGQY61FPnXqHR49X8abK1CDGNOV2A==
X-Received: by 2002:a05:6871:2905:10b0:526:25e9:3bc8 with SMTP id 586e51a60fabf-52625e944eemr14329135fac.61.1798833769739;
        Fri, 01 Jan 2027 12:02:49 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 6/9] io_uring: start a linked timeout before the first attempt in io-wq
Date: Fri,  1 Jan 2027 20:02:32 +0000
Message-ID: <20270101200235.2868480-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200235.2868480-1-axboe@kernel.dk>
References: <20270101200235.2868480-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit 2604d657a316a4966d12a531133a0dcf69cf87be upstream.

A linked timeout never fires if the first attempt of its request is made by
an io-wq worker and that attempt blocks or only arms poll. Neither the
request nor the timeout completes. Three kinds of requests are affected:

- opcodes that always run in io-wq, such as a splice from an empty pipe,
  and an IOSQE_ASYNC open of a FIFO
- a request that follows another one in a link, if the worker that finished
  the first one goes on with it, such as a read from an empty pipe after an
  fsync
- an IOSQE_ASYNC multishot accept or recv, for which io_wq_submit_work()
  arms poll without calling io_issue_sqe()

io_wq_submit_work() used to start the timeout before it issued the request.
Since the commit below, __io_issue_sqe() prepares the timeout and queues it
only after def->issue() returns, which is too late for the first two kinds
and is not reached for the third.

Start the timeout in io_wq_submit_work() again. __io_issue_sqe() then finds
REQ_F_ARM_LTIMEOUT cleared, and nothing changes for requests that are first
issued inline.

Fixes: b53e523261bf ("io_uring: always arm linked timeouts prior to issue")
Cc: stable@vger.kernel.org
Suggested-by: Jens Axboe <axboe@kernel.dk>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Tested-by: Yun Wang <arsenova@a7snv.com>
Link: https://patch.msgid.link/20261229184643.98541-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.1 doesn't have __io_issue_sqe(), nor the multishot check in
io_wq_submit_work() that only arms poll. Adjust the comment to match]
---
 io_uring/io_uring.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index dd701b3ba6a8..4270679e2493 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1841,6 +1841,17 @@ void io_wq_submit_work(struct io_wq_work *work)
 		goto fail;
 	}
 
+	/*
+	 * The first issue attempt may block. Start a linked timeout before
+	 * it.
+	 */
+	if (req->flags & REQ_F_ARM_LTIMEOUT) {
+		struct io_kiocb *link = __io_prep_linked_timeout(req);
+
+		if (link)
+			io_queue_linked_timeout(link);
+	}
+
 	if (req->flags & REQ_F_FORCE_ASYNC) {
 		bool opcode_poll = def->pollin || def->pollout;
 
-- 
2.55.0

