Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254880;
	b=vQEk4fpoaoYkB3RqQSMrz55xiiQu3wQeAQ6ookBOzgh2eEZIYdevoe4ZA8UDZH99cNjB
	 mgehOzc7b1iYOmKaUVzClgLpS+awFCRJYhG5hEUvl7jHx9azrUpdVBmUzTduOCUP0FS80
	 XdKSUtWZU+tuGYgD91+aRCQFQhEREpvNqStpz1WJPlsB9RqbcIyyH0q3UoBhq01PlriLX
	 Qg7Lt6y2gGD3zySVWYRDOcS9APmnaOS1udrZLPbwDZ7PvRx5JkCLsu24lH0MHkrNE7bbs
	 TYG6OXueRoUgkebIeF5Hpi+8V2ewvnxcTG4sqsW3C+vl2zWcnJuqsEGoyZm3ia3V61Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s6qXAU1DJBiLEuMqO1w+KLKHN1V4Y8vnbe7M2kbVdlE=;
	b=APZdugmdlz2s1XcK3oTJfB30QHslePx6DtNigZ8XWJlR1WyehkHr0NM8aMHrMyQIAhWA
	 NBsTALP5bXl/t6ztLTmr3ts1X4rbFUY7dkb++hcVrB4yiLzllg6S++RUPA0X/rd4dM99h
	 Nwz/3Hi7wmCBJaaic0bQNWZkZLUuTxSa/6GNVMBD862frzBQc/rOwtWOhoHGWgKd64RWK
	 8S1nrzxX8dWzw+YtZ7kRq6UdecHQs/mhtcujMSQJgHNVHgy61bLz73GUjfNJHUkr21Yp3
	 hepTaxcvssp0aU9Anx+k90p/Y0BMr80gPNCVQkbHwOCJfWgey6uHln/hesX/J7OMbAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nD2ecUg3;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C03606A32C
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C03606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nD2ecUg3
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-866c0001811so780770a34.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254879; x=1798859679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s6qXAU1DJBiLEuMqO1w+KLKHN1V4Y8vnbe7M2kbVdlE=;
        b=nD2ecUg3GY2piMjKEmE80kUKOzf6CQRN5Ll8OUozV0dPIJcs4Fb8unGcU8zUscCOun
         0xASDloqZe/KGJ7ZpydS9X2CHcbkrWRSewn80bysso7prMJOYRV3RkRO4OJur9cUYTIV
         2mvidCtLc6j1eEaYvWVjRTF81aymvVHMsJYhK2hSVFlIujFLbql/JWDEmgTEyNGbqis8
         BhvBEvaMUAuV8kkR1lp0W9kFODQdPzo5uRgG1HtKVTn6Iwsgb1MTOvbSH+VO6PqJRybv
         N1h1DjazmRpHVgUBbX0EqvPc545NfV8f3+/K3fdQz73l+MQggiLSjU/8gGlDcjj8CE6I
         s57w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254879; x=1798859679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s6qXAU1DJBiLEuMqO1w+KLKHN1V4Y8vnbe7M2kbVdlE=;
        b=dQY95Hg+mLNDBgiG4XYmzBPi6zAnUk7znOiIY47blT5DASfjf5nO2b3Lr1xGSPZDdY
         Kef7Dl5BZuUrcVrv+e/n2HxSpjzZ57OaliKyPUAhIFuGJe5OEuY1qZKUJ0CH5skXDyLw
         Rw+xVE9neno6r18490HnhZNFWJMZvXfGh1x55yXQBR7/yub0UW8z7McGkkUmOnCD2MkU
         BJc9611C6lywaKTHUWDj/81AlASW8uSpgo5JSWoC1GLCbTIyVun6XpbWe8IPYq8I9+I1
         1l7EIBBaM4kYGz+OZivAuDd2pRqfzdjvTd91F7+yiogSWh+WEVg8FP29CbB8A752a2om
         GI/Q==
X-Gm-Message-State: AB4q+uFhpXdRQ6wK8s3gOm5Z1TGl8c30sSQXnZ1tIuz1+18q8pm+Z85z
	Wk18zbOlMPEL3Xd1Aroml/0pFNVPPZbRn4PkHYMlW5dgYwge7tWya1UnFu63itOh7xU=
X-Gm-Gg: AZFdTZfATjhJHIDDWIKhBlfqHvpkCArb1cbC8V4HGWXjU56yTXAoiyozjGNbcK5EgBI
	CjGal/wM8w59fjoAfL1bYAKRvIXiJMrNALN+8rqM+Y+lF9ou1KkAtgZ2yvte45ZK0LZKZQqR0A8
	KWhXuu4lhjcJerVl8q/b+PB0KN1vWObBnU1sLIkcXkrx1ms65GWC3RJBhmEAryKg5OzC+eNUl4w
	+Uq3wTWWKC9HeoRipf2h3BhqBqhmxTmvU9DwR3XMJKn7c2FlaunauSHw6bXBQfpuV0Flkc6HW39
	bvQEOHYw3WHG5qRMcWbrCMWKzyn8tq5Sp385QUmVOxYkpbrBQkDxZ5FA0ZE0iSavnon4484lJFK
	E2nsc3q/9vA59Cy12Cgti8B5y/DEIdJNWVUGQvn+aJ+D0fcMVbuhRPRiPnuA4zx07UhMY0VJL2S
	/cGvhx/Jwy8nrFwngnFZrDqwUnmwXx6bJSqtTmo6jElAUqKwVzLUvU9EYbyB5gBEWdgQSbcRY7F
	z8xcLt73+QIleIeMnkReoHkVfoYExGV+YsDJFMP60jdb+UCMCvqM66MUfFfUAxjrf+am6zXOf1E
	6Hvgjo9/53ni99ejBaQmiZMtJuXFKV2Qb4Zrd4I7yuEstpIcFYTIZrGm32cT3072ZIx78UJkUD3
	GhZ2PeDkhDvPcOacnHNuLZNGzIMORvKnelrPP3StDFBHQoJRAJEsworDkv0s=
X-Received: by 2002:a05:6830:2302:b0:866:1c15:a466 with SMTP id 46e09a7af769-86684026007mr12279313a34.22.1798254879405;
        Fri, 25 Dec 2026 19:14:39 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 01/21] io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
Date: Sat, 26 Dec 2026 03:14:13 +0000
Message-ID: <20261226031434.3144574-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit d7b3d59c8d1e1db3ab5461d81f86dbf4f1dae075 upstream.

The io-wq CPU hotplug callbacks set a CPU in wq->cpu_mask when it comes
online and clear it when it goes offline, if the io-wq has a worker at
that time. Since commit 0659e44ce739 ("io_uring/io-wq: apply the current
cpuset to new workers"), that mask is the affinity registered with
IORING_REGISTER_IOWQ_AFF, or all possible CPUs. So CPU hotplug changes
the affinity:

- A CPU that comes online is added to the registered mask. With CPUs
  0-1 registered, after CPU 3 goes offline and online, a new worker has
  Cpus_allowed_list 0-1,3. Suspend to RAM does this to every non-boot
  CPU.

- A CPU that goes offline while the io-wq has a worker, and comes back
  when it has none, is left out of the mask, registered or not.

The callbacks date from when io-wq had one mask per NUMA node, started
from cpumask_of_node(). The mask now starts from cpu_possible_mask and
needs no update on hotplug. Remove the callbacks.

Fixes: 0e03496d1967 ("io-wq: use private CPU mask")
Cc: stable@vger.kernel.org # 6.6.x: 0659e44ce739: io_uring/io-wq: apply the current cpuset to new workers
Cc: stable@vger.kernel.org # v6.4+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104926.1213768-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io-wq.c | 68 ------------------------------------------------
 1 file changed, 68 deletions(-)

diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index d2ef08d65ec8..41b858e3db90 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -13,7 +13,6 @@
 #include <linux/percpu.h>
 #include <linux/slab.h>
 #include <linux/rculist_nulls.h>
-#include <linux/cpu.h>
 #include <linux/cpuset.h>
 #include <linux/task_work.h>
 #include <linux/audit.h>
@@ -125,8 +124,6 @@ struct io_wq {
 	atomic_t worker_refs;
 	struct completion worker_done;
 
-	struct hlist_node cpuhp_node;
-
 	struct task_struct *task;
 
 	struct io_wq_acct acct[IO_WQ_ACCT_NR];
@@ -138,8 +135,6 @@ struct io_wq {
 	cpumask_var_t cpu_mask;
 };
 
-static enum cpuhp_state io_wq_online;
-
 struct io_cb_cancel_data {
 	work_cancel_fn *fn;
 	void *data;
@@ -1422,12 +1417,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
 	wq->task = get_task_struct(data->task);
 	atomic_set(&wq->worker_refs, 1);
 	init_completion(&wq->worker_done);
-	ret = cpuhp_state_add_instance_nocalls(io_wq_online, &wq->cpuhp_node);
-	if (ret) {
-		put_task_struct(wq->task);
-		goto err;
-	}
-
 	return wq;
 err:
 	io_wq_put_hash(data->hash);
@@ -1545,7 +1534,6 @@ static void io_wq_destroy(struct io_wq *wq)
 		.cancel_all	= true,
 	};
 
-	cpuhp_state_remove_instance_nocalls(io_wq_online, &wq->cpuhp_node);
 	io_wq_cancel_pending_work(wq, &match);
 	free_cpumask_var(wq->cpu_mask);
 	io_wq_put_hash(wq->hash);
@@ -1560,49 +1548,6 @@ void io_wq_put_and_exit(struct io_wq *wq)
 	io_wq_destroy(wq);
 }
 
-struct online_data {
-	unsigned int cpu;
-	bool online;
-};
-
-static bool io_wq_worker_affinity(struct io_worker *worker, void *data)
-{
-	struct online_data *od = data;
-
-	if (od->online)
-		cpumask_set_cpu(od->cpu, worker->wq->cpu_mask);
-	else
-		cpumask_clear_cpu(od->cpu, worker->wq->cpu_mask);
-	return false;
-}
-
-static int __io_wq_cpu_online(struct io_wq *wq, unsigned int cpu, bool online)
-{
-	struct online_data od = {
-		.cpu = cpu,
-		.online = online
-	};
-
-	rcu_read_lock();
-	io_wq_for_each_worker(wq, io_wq_worker_affinity, &od);
-	rcu_read_unlock();
-	return 0;
-}
-
-static int io_wq_cpu_online(unsigned int cpu, struct hlist_node *node)
-{
-	struct io_wq *wq = hlist_entry_safe(node, struct io_wq, cpuhp_node);
-
-	return __io_wq_cpu_online(wq, cpu, true);
-}
-
-static int io_wq_cpu_offline(unsigned int cpu, struct hlist_node *node)
-{
-	struct io_wq *wq = hlist_entry_safe(node, struct io_wq, cpuhp_node);
-
-	return __io_wq_cpu_online(wq, cpu, false);
-}
-
 int io_wq_cpu_affinity(struct io_uring_task *tctx, cpumask_var_t mask)
 {
 	cpumask_var_t allowed_mask;
@@ -1669,16 +1614,3 @@ int io_wq_max_workers(struct io_wq *wq, int *new_count)
 
 	return 0;
 }
-
-static __init int io_wq_init(void)
-{
-	int ret;
-
-	ret = cpuhp_setup_state_multi(CPUHP_AP_ONLINE_DYN, "io-wq/online",
-					io_wq_cpu_online, io_wq_cpu_offline);
-	if (ret < 0)
-		return ret;
-	io_wq_online = ret;
-	return 0;
-}
-subsys_initcall(io_wq_init);
-- 
2.55.0

